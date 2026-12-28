---
name: A cardinal bound for weakly Lindelöf spaces with a regular $G_\delta$-diagonal
kind: implication
hypotheses: [regular-gdelta-diagonal, weakly-lindelof]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.RegularGDeltaDiagonal.cardinality_of_weaklyLindelof
references:
  - source: gotchev-regular-diagonals
    locator: Corollary 4.5
---
## Statement

Every [weakly Lindelöf](../properties/weakly-lindelof.md) space with a
[regular $G_\delta$-diagonal](../properties/regular-gdelta-diagonal.md)
has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

Write $\Delta_X=\bigcap_n\overline{W_n}$ where each $W_n$ is an open
neighbourhood of the diagonal in $X^2$. At each $n$ the open sets $U$
with $U\times U\subseteq W_n$ cover $X$. Choose a countable subfamily
$\mathcal U_n$ with dense union.

Consider the closures of unions of subfamilies of
$\bigcup_n\mathcal U_n$. These closed sets separate points. Indeed,
if $x\ne y$, choose $n$ with $(x,y)\notin\overline{W_n}$ and an open
rectangle $A\times B$ about $(x,y)$ missing $W_n$. The members of
$\mathcal U_n$ meeting $A$ have union dense in $A$. Each misses $B$,
since its square lies in $W_n$. The closure of their union thus contains
$x$ and misses $y$.

There are at most $\mathfrak c$ such closed sets. Each point is
determined by which ones contain it, giving the bound
$|X|\le 2^{\mathfrak c}$. $\blacksquare$
