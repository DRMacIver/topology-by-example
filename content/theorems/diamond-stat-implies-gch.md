---
name: Diamond for stationary systems implies GCH
kind: general
axiom_implication: {hypothesis: diamond-for-stationary-systems, conclusion: gch}
status: lean
lean: TopologyByExample.DiamondCovers.gch
---
## Statement

[Diamond for stationary systems](../axioms/diamond-for-stationary-systems.md)
implies the [generalized continuum hypothesis](../axioms/gch.md).

## Proof

Let $\kappa$ be infinite. Apply the principle on $\kappa^+$ to the
constant system whose value is all of $\kappa^+$. For each $A\subseteq\kappa$,
extend its characteristic function by zero to $\kappa^+$. Some guess at
a stage $\alpha>\kappa$ agrees with this function below $\alpha$, since
the correct guesses form a [stationary set](../glossary/club-and-stationary-sets.md).
Reading the guesses above $\kappa$ on the first $\kappa$ coordinates
therefore recovers every subset of $\kappa$. This gives
$2^\kappa\leq\kappa^+$, and Cantor's theorem gives the reverse inequality. $\blacksquare$
