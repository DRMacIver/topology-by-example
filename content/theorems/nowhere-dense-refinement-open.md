---
name: 'The criterion for α-openness'
kind: general
concerns:
  operators: [nowhere-dense-refinement]
status: lean
lean: TopologyByExample.NowhereDenseRefinement.isOpen_iff
---
## Statement

A set $A$ is open in the [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
of $X$ if and only if
$$
 A\subseteq\operatorname{int}\overline{\operatorname{int} A},
$$
where both interiors and the closure are taken in $X$.

## Proof

Suppose $A$ is open in $X^\alpha$ and $x\in A$. Choose an open set
$U$ and a nowhere dense set $E$ in $X$ with $x\in U\setminus E\subseteq A$.
Then $U\setminus\overline E$ is an open subset of $A$ dense in $U$.
Consequently $U\subseteq\overline{\operatorname{int} A}$, proving
the inclusion.

Conversely, let $U=\operatorname{int}\overline{\operatorname{int} A}$
and suppose $A\subseteq U$. Then $U\setminus A$ lies in the boundary
of the open set $\operatorname{int} A$, hence is nowhere dense. Therefore
$A=U\setminus(U\setminus A)$ is open in $X^\alpha$. $\blacksquare$
