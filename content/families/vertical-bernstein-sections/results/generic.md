---
name: 'Dense open sets in the fibres'
order: 7
status: lean
lean: TopologyByExample.VerticalBernstein.residual_dense
---
## Statement

If $O$ is open and dense in $Y_S$, then $O$ has dense trace in the
fibre over $a$ for a residual set of $a\in S$.

## Proof

For each member $T$ of a [countable base](../values/second-countable.md)
of $Y_S$, the set
$$
  (S\setminus\overline{\pi[T]})\cup\pi[T\cap O]
$$
is open by [openness of projection](projection.md). It is dense,
since any open set meeting $\pi[T]$ lifts to an open set meeting
$T$ and hence $T\cap O$. On the intersection of these countably
many dense open sets each basic set meeting the fibre meets $O$
in the same fibre. $\blacksquare$
