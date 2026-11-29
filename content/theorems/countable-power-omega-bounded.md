---
name: A countable power of an ω-bounded space is ω-bounded
kind: transfer
operator: countable-power
rule: all-implies
property: omega-bounded
status: lean
lean: TopologyByExample.omegaBounded_pi_nat
lean_proof: "TopologyByExample.omegaBounded_pi_nat h1"
---
## Statement

If $X$ is [ω-bounded](../properties/omega-bounded.md), then so is
$X^{\mathbb{N}}$.

## Proof

This is the case $X_n = X$ for every $n$ of the theorem that
[products of ω-bounded spaces are ω-bounded](product-omega-bounded.md).
$\blacksquare$
