---
name: 'An upper bound test for ultrafilter selections'
order: 13
status: lean
lean: TopologyByExample.MichaelScale.chooses_iff
---
## Statement

A space $X$ is [$U$-Menger](selection.md) exactly when it is Lindelöf
and each map $f:X\to\mathbb N^{\mathbb N}$ with all coordinate
sublevels $\{x:f(x)(n)\leq k\}$ open has a bound $g$ with
$$
  \{n:f(x)(n)\leq g(n)\}\in U
$$
for each $x$.

## Proof

*From selections to bounds.* Selections for repetitions of one cover give a countable subcover.
For the bound, use the sublevel covers and take the largest selected
index at each step, or zero if the selection is empty.

*From bounds to selections.* Take countable subcovers. The first index covering
$x$ in each subcover gives a map with open sublevels. An upper
bound provides finite initial segments with the required coverage.
For the empty space take empty selections. $\blacksquare$
