---
name: The Kolmogorov quotient is discrete
status: lean
lean: TopologyByExample.IndiscreteSums.discreteTopology_separationQuotient_pointSum
order: 1
---
## Statement

Call two points of $X$ *indistinguishable* when they have exactly the same neighbourhoods, and
let $q : X \to X_0$ be the quotient map onto the set $X_0$ of classes of indistinguishable
points, with the quotient topology (the *Kolmogorov quotient* of $X$). Then $X_0$ is discrete.

## Proof

The point $a$ lies in the open set $\{a\}$, which contains neither $b$ nor $c$, so $a$ is
distinguishable from both; $b$ and $c$ lie in exactly the same open sets, $\{b, c\}$ and $X$.
So $X_0$ has the two points $q(a)$ and $q(b) = q(c)$. The preimages $q^{-1}(\{q(a)\}) = \{a\}$
and $q^{-1}(\{q(b)\}) = \{b, c\}$ are open, so both points of $X_0$ are open in the quotient
topology, and $X_0$ is discrete. $\blacksquare$
