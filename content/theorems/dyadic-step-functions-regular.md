---
name: The space of dyadic step functions is regular iff the space is
kind: transfer
operator: dyadic-step-functions
rule: iff-all
property: regular
status: lean
lean: TopologyByExample.DyadicSteps.regularSpace_iff
---
## Statement

The [space of dyadic step functions](../operators/dyadic-step-functions.md) $S(X)$ is [regular](../properties/regular.md) if and only if $X$ is.

## Proof

*If $S(X)$ is regular.* The property passes to subspaces, by the theorem that [subspaces of regular spaces are regular](subspace-regular.md), and the constant functions form [a copy of $X$](dyadic-step-functions-constants.md) in $S(X)$.

*If $X$ is regular.* Let $W$ be a neighbourhood of $f\in S(X)$. By the theorem on [neighbourhood bases](dyadic-step-functions-neighbourhoods.md) there is $N(f,U,r)\subseteq W$ with $r<1$ and $x\in U_x$ for all $x$. For each $x$ choose an open $V_x\ni x$ with $\overline{V_x}\subseteq U_x$, and let $q=(r+1)/2$. The complement of the set $K=\{g:\lambda\{t:g(t)\in\overline{V_{f(t)}}\}\ge q\}$ is the set of all $g$ with $\lambda\{t:g(t)\notin\overline{V_{f(t)}}\}>1-q$. It is open by the same theorem, so $K$ is closed. It contains the neighbourhood $N(f,V,q)$ of $f$, and $K\subseteq N(f,U,r)\subseteq W$, because $q>r$. $\blacksquare$
