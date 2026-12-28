---
name: A continuum bound for almost Lindelöf spaces with a regular $G_\delta$-diagonal
kind: implication
hypotheses: [regular-gdelta-diagonal, almost-lindelof]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.RegularGDeltaDiagonal.cardinality_of_almostLindelof
references:
  - source: gotchev-regular-diagonals
    locator: Theorem 4.16
---
## Statement

Every [almost Lindelöf](../properties/almost-lindelof.md) space with a
[regular $G_\delta$-diagonal](../properties/regular-gdelta-diagonal.md)
has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

Choose open neighbourhoods $W_n$ of the diagonal in $X^2$ such that
$\bigcap_n\overline{W_n}=\Delta_X$. For each $n$ the open sets $U$ with
$U\times U\subseteq W_n$ cover $X$, since every point of the diagonal
has a basic open rectangle about it inside $W_n$. Choose a countable
subfamily $\mathcal U_n$ whose closures cover $X$.

For each $x$ record the members of $\bigcup_n\mathcal U_n$ whose
closures contain $x$. If $x$ and $y$ have the same record, then for
each $n$ some $U\in\mathcal U_n$ satisfies
$$
(x,y)\in\overline U\times\overline U
=\overline{U\times U}\subseteq\overline{W_n}.
$$
Thus $x=y$. Each record is a subset of a countable set, so there are
at most $\mathfrak c$ points. $\blacksquare$
