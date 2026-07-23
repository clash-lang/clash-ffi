#!/bin/sh

# This is just a minimalistic script for demonstrating the process of
# running the clash-ffi example using the Icarus Verilog VVP runtime
# engine. The script is not designed to work in any possible system
# environment and may not work immediately for you. It is intended to
# serve as an easy starter instead. Adapt it to your needs if it's not
# working out-of-the-box for you.

###############################

# Adjust these variables if the tools are not in your PATH already

# Cabal
# https://www.haskell.org/cabal
CABAL=cabal
# Clash (install `clash-ghc` separately)
# https://clash-lang.org/install/
CLASH=clash
# Icarus Verilog VVP runtime engine
# http://iverilog.icarus.com
IVERILOG=iverilog
VVP=vvp
# Clash example included in this repository
EXAMPLES=.

###############################

${CABAL} build clash-ffi-example || exit $?
${CLASH} --verilog -i${EXAMPLES} ${EXAMPLES}/Calculator.hs || exit $?
${IVERILOG} verilog/Calculator.topEntity/topEntity.v -o Calculator.vvp \
  || exit $?
echo ""
echo "Running Icarus Verilog VVP runtime engine:"
echo ""
${VVP} -Mlib -mlibclash-ffi-example Calculator.vvp
