---
name: Dyadic step functions with values in a second countable $G_\delta$ space
kind: transfer
operator: dyadic-step-functions
clauses:
  - [~arg1.second-countable, ~arg1.gdelta-space, result.gdelta-space]
status: lean
lean: TopologyByExample.DyadicSteps.gDeltaSpace
lean_proof: "fun h k ↦ by let := h; let := k; exact TopologyByExample.DyadicSteps.gDeltaSpace"
---
## Statement

If $X$ is a [second countable](../properties/second-countable.md) [$G_\delta$ space](../properties/gdelta-space.md), then the [space of dyadic step functions](../operators/dyadic-step-functions.md) $S(X)$ is a $G_\delta$ space.

## Proof

*Reduction to a subbase.* Let $Z$ be a second countable space with a subbase whose members are countable unions of closed sets. Then every open set of $Z$ is such a union, so $Z$ is a $G_\delta$ space. Indeed, a finite intersection of countable unions of closed sets is a countable union of closed sets. So the members of the base given by the subbase have the property. Every open set of the second countable space $Z$ is the union of countably many members of this base.

The space $S(X)$ is [second countable](dyadic-step-functions-second-countable.md), and the sets $M(C,U,r)$ form a subbase. Write $U=\bigcup_nF_n$ with closed sets $F_1\subseteq F_2\subseteq\cdots$. Every $g\in S(X)$ has finitely many values, so $g^{-1}(U)=g^{-1}(F_n)$ for all large $n$. Hence
$$M(C,U,r)=\bigcup_{n,k\ge1}\{g:\lambda(C\cap g^{-1}(F_n))\ge r+\tfrac1k\}.$$
The complement of $\{g:\lambda(C\cap g^{-1}(F_n))\ge s\}$ is the open set $M(C,X\setminus F_n,\lambda(C)-s)$. So $M(C,U,r)$ is a union of countably many closed sets. $\blacksquare$
