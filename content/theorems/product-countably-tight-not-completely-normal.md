---
name: A nondiscrete countably tight factor obstructs complete normality
kind: transfer
operator: product
clauses:
  - [arg1.perfectly-normal, ~arg2.t1, ~arg2.countable-tightness, arg2.discrete, ~result.completely-normal]
  - [arg2.perfectly-normal, ~arg1.t1, ~arg1.countable-tightness, arg1.discrete, ~result.completely-normal]
status: lean
lean: TopologyByExample.not_completelyNormal_prod_countablyTight
lean_proof: |
  ⟨fun _ _ h ↦ by
    by_contra! hbad
    exact TopologyByExample.not_completelyNormal_prod_countablyTight hbad.1 hbad.2 h,
   fun _ _ h ↦ by
    by_contra! hbad
    exact TopologyByExample.not_completelyNormal_prod_countablyTight hbad.1 hbad.2
      ((Homeomorph.prodComm Y X).isInducing.completelyNormalSpace)⟩
---
## Statement

Suppose $Y$ is nondiscrete, countably tight and $T_1$. If $X\times Y$
is completely normal, then $X$ is perfectly normal.

## Proof

Choose a nonisolated point $y\in Y$ and a countable subset $C$ of
$Y\setminus\{y\}$ with $y\in\overline C$. For a closed set $F\subseteq X$,
the sets $(X\setminus F)\times\{y\}$ and $F\times C$ are separated,
so they have disjoint open neighbourhoods $U$ and $V$, respectively.
Then
$$F=\bigcap_{z\in C}\{x:(x,z)\in V\}.$$
Indeed, for $x\notin F$ the section of $U$ at $x$ is a neighbourhood
of $y$, so meets $C$. This expresses $F$ as a countable intersection of
open sets. Since $X$ is normal as a subspace of a completely normal space,
it is perfectly normal. $\blacksquare$
