---
name: Rational homology
order: 1
status: lean
lean: TopologyByExample.OddCube.rational
---
## Statement

In positive degrees $H_n(V;\mathbb Q)$ is one-dimensional for
$n=1,2$ and zero for $n>2$.

## Proof

By [transfer](../../../theorems/cubical-graph-quotient-homology.md)
it suffices to keep the sign characters trivial on $G$. These
are the characters with supports $S_a=\{v:a\cdot c_v=1\}$,
$a\in\mathbb F_2^4$, since they factor through the label map.

Restrict to each $S_a$ and [delete](../../../theorems/cubical-graph-character-deletion.md)
the largest vertex whose closed neighbourhood lies in that of
some other vertex, repeating until none remains eligible.
For $a=0000$ the set is empty. For $a=0001,\ldots,1111$ in
increasing binary order, the numbers of remaining vertices are
$$
1,\ 1,\ 2,\ 1,\ 1,\ 1,\ 1,\ 1,\ 1,\ 1,\ 1,\ 1,\ 4,\ 1,\ 1.
$$
Graphs on at most one vertex give a point or an interval, hence
no positive homology. There are two exceptions.

* For $0011$ the set is $\{4,6,8\}$. Delete $6$, leaving the
  nonadjacent pair $4,8$. Its cubical space is a square boundary,
  whose first homology changes sign under either reflection.
* For $1101$ the set is $\{0,1,2,6,7\}$. Delete $2$, leaving
  the two nonadjacent pairs $0,1$ and $6,7$, with all cross edges.
  The cubical space is a product of two square boundaries.
  Each of the four reflections reverses the top homology class,
  while each of the two first homology generators is fixed by
  the reflections in the other factor.

Thus the first character supplies one generator in degree one
and the second supplies one in degree two. Neither contributes
in any other positive degree. $\blacksquare$
