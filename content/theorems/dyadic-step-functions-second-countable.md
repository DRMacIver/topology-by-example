---
name: The space of dyadic step functions is second countable iff the space is
kind: transfer
operator: dyadic-step-functions
rule: iff-all
property: second-countable
status: lean
lean: TopologyByExample.DyadicSteps.secondCountableTopology_iff
---
## Statement

The [space of dyadic step functions](../operators/dyadic-step-functions.md) $S(X)$ is [second countable](../properties/second-countable.md) if and only if $X$ is.

## Proof

*If $S(X)$ is second countable.* The property passes to subspaces, by the theorem that [subspaces of second countable spaces are second countable](subspace-second-countable.md), and the constant functions form [a copy of $X$](dyadic-step-functions-constants.md) in $S(X)$.

*If $X$ is second countable.* Let $\mathcal B$ be a countable base of $X$. There are countably many dyadic sets $C$, finite unions $V$ of members of $\mathcal B$, and rational numbers $q$. We show that every set $M(C,U,r)$ is a union of sets $M(C,V,q)$ of this kind. Let $g\in M(C,U,r)$ and choose a rational $q$ with $r<q<\lambda(C\cap g^{-1}(U))$. The function $g$ has finitely many values. So there is a finite union $V\subseteq U$ of members of $\mathcal B$ that contains all values of $g$ that are in $U$. Then $C\cap g^{-1}(V)=C\cap g^{-1}(U)$, and $g\in M(C,V,q)\subseteq M(C,U,r)$. So the countably many sets $M(C,V,q)$ generate the topology, and their finite intersections form a countable base. $\blacksquare$
