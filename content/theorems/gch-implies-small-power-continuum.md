---
name: Under GCH the power set of the continuum has size below $\aleph_\omega$
kind: general
status: lean
lean: TopologyByExample.UpperSetSupercontinuumOrdinal.small_power
axiom_implication:
  hypothesis: gch
  conclusion: '~power-continuum-at-least-aleph-omega'
---
## Statement

The [generalized continuum hypothesis](../axioms/gch.md) implies
[$2^{\mathfrak c}<\aleph_\omega$](../axioms/power-continuum-at-least-aleph-omega.md).

## Proof

Apply GCH at $\aleph_0$ and $\aleph_1$. The first application gives
$\mathfrak c=\aleph_1$, and the second gives
$2^{\mathfrak c}=\aleph_2<\aleph_\omega$. $\blacksquare$
