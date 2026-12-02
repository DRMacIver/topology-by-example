---
name: Every subset is a Gδ set
status: lean
lean: TopologyByExample.BingExampleH.isGδ_set
---
## Statement

Every subset of $X$ is a $G_\delta$ set.

## Proof

The distinguished set $M$ and the height levels
$L_n=\{x\notin M:x(\varnothing)\le n\}$ form a countable cover by closed
discrete subspaces. Every subset of a closed discrete subspace is closed in
$X$. Thus every subset of $X$ is a countable union of closed sets. Applying
this to its complement shows that every subset is $G_\delta$.
$\blacksquare$
