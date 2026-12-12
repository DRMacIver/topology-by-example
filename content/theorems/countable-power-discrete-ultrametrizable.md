---
name: Countable powers of discrete spaces are ultrametrizable
kind: transfer
operator: countable-power
clauses:
  - [~arg1.discrete, result.ultrametrizable]
lean_proof: "fun h ↦ let _ := h; TopologyByExample.ultrametrizable_nat_power"
status: lean
lean: TopologyByExample.ultrametrizable_nat_power
---
## Statement

The countable power of a discrete space is ultrametrizable.

## Proof

For two distinct sequences, let their distance be $2^{-n}$ where
$n$ is the first index at which they differ. Equal sequences have
distance zero. If the first and third sequences differ at index $n$,
one of the two successive pairs differs there, giving the strong
triangle inequality. Open balls of radius $2^{-n}$ prescribe the
initial segment through index $n$, so form a product base. $\blacksquare$
