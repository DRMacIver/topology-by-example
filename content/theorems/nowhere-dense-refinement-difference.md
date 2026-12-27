---
name: 'A single deletion suffices for α-open sets'
kind: general
concerns:
  operators: [nowhere-dense-refinement]
status: lean
lean: TopologyByExample.NowhereDenseRefinement.isOpen_iff_diff
---
## Statement

The open sets in the [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
of $X$ are exactly the sets $U\setminus E$ for $U$ open and $E$ nowhere
dense in $X$.

## Proof

Such differences are basic open sets. Conversely, for a refined open set
$A$, the [criterion for α-openness](nowhere-dense-refinement-open.md)
gives $A\subseteq U=\operatorname{int}\overline{\operatorname{int} A}$.
As in that proof, $U\setminus A$ lies in a nowhere dense boundary.
Delete it from $U$ to obtain $A$. $\blacksquare$
