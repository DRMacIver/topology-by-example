---
name: "Refining a discrete cover to a closed discrete cover"
kind: implication
hypotheses: [sigma-discrete, t1, gdelta-space]
conclusion: sigma-closed-discrete
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.sigmaClosedDiscrete
---
## Statement

Every [σ-discrete](../properties/sigma-discrete.md) [$T_1$ space](../properties/t1.md)
which is a [$G_\delta$ space](../properties/gdelta-space.md)
is [σ-closed-discrete](../properties/sigma-closed-discrete.md).

## Proof

Let $D$ be a discrete layer. For each $x\in D$ choose an open $U_x$
meeting $D$ only in $x$. Since $\{x\}$ is closed, $U_x\setminus\{x\}$
is open and disjoint from $D$, so $U_x$ meets $\overline D$ only in $x$.
Consequently $D=\overline D\cap\bigcup_{x\in D}U_x$.
The open union is $F_\sigma$ by hypothesis, so $D$ is a countable
union of closed sets. These are still discrete. Repeat for each layer
to obtain a countable cover by closed discrete sets. $\blacksquare$
