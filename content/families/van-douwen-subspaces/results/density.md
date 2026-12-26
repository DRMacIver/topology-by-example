---
name: Density and infinite intersections with branches
order: 1
status: lean
lean: TopologyByExample.VanDouwen.dense_iff_positive
---
## Statement

The subspace $S$ is dense in $X$ if and only if $S$ is positive.

## Proof

*Positive sets are dense.* For each $x\in X$ there is a branch $A$
with $L(A)=x$ and $A\cap S$ infinite. Every neighbourhood of $x$
[contains all but finitely many points of $A$](../../../spaces/van-douwen-space/results/convergent-members.md),
so meets $S$.

*Dense sets are positive.* For $x\in X\setminus S$, density places
$x$ in the closure of $S$. By the
[closure argument for van Douwen’s space](../../../spaces/van-douwen-space/frechet-urysohn.md),
$x$ is the label of a branch meeting $S$ infinitely. If only finitely
many branches met $S$ infinitely, $X\setminus S$ would therefore be
finite. But a cofinite set meets every branch infinitely. $\blacksquare$
