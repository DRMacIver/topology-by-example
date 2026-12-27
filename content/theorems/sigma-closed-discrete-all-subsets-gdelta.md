---
name: "Descriptive complexity of subsets of σ-closed-discrete spaces"
kind: general
concerns: {properties: [sigma-closed-discrete, gdelta-space]}
status: lean
lean: TopologyByExample.SigmaClosedDiscreteSpace.isGδ
---
## Statement

Every subset of a [σ-closed-discrete](../properties/sigma-closed-discrete.md)
space is both $F_\sigma$ and $G_\delta$.

## Proof

Let $X=\bigcup_n D_n$ with each $D_n$ closed and discrete.
Each subset $A\subseteq X$ is the union of the sets $A\cap D_n$,
which are closed in $D_n$ and hence in $X$. This makes $A$ an
$F_\sigma$ set. Apply the same argument to the complement and
take complements to see that $A$ is $G_\delta$. $\blacksquare$
