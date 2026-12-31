---
name: 'Full sequence diagonals imply $\alpha_2$'
kind: general
concerns:
  properties: [alpha-2]
status: lean
lean: TopologyByExample.Alpha.two_of_diagonal
---
## Statement

Suppose that for any array $(x_{n,m})$ in a space $X$ whose rows
converge to a common point $x$, some sequence $(x_{n,j(n)})_n$
converges to $x$. Then $X$ has [$\alpha_2$](../properties/alpha-2.md).

## Proof

Given countably infinite sets $S_n$ converging to $x$, repeat each
infinitely often in a single list. Thin the listed sets to pairwise
disjoint infinite subsets by visiting the list in an order that
visits each entry infinitely often, each time taking one fresh point.
Enumerate the resulting subsets injectively, obtaining an array to
which the hypothesis applies. The chosen terms are distinct. Their
range converges to $x$ and meets each $S_n$ infinitely often.
$\blacksquare$
