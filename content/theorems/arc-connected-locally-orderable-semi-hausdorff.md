---
name: 'Locally orderable arc connected spaces are semi-Hausdorff'
kind: implication
hypotheses: [locally-orderable, arc-connected]
conclusion: semi-hausdorff
status: lean
lean: TopologyByExample.HalfLineBridges.semi_hausdorff_of_arcs
---
## Statement

A [locally orderable](../properties/locally-orderable.md)
[arc connected](../properties/arc-connected.md) space is
[semi-Hausdorff](../properties/semi-hausdorff.md).

## Proof

First, every nondegenerate connected subset of a linearly ordered
space with its order topology has nonempty interior. Given $a<b$ in
the subset, connectedness puts the interval $[a,b]$ in it, and forces
$(a,b)$ to be nonempty. Otherwise the open rays below $b$ and above
$a$ would separate the subset.

Now let $P$ be an arc from $x$ to $y$. Every neighbourhood of $y$
contains a final subarc of positive length lying inside the interior
of an orderable neighbourhood of $y$. By the preceding observation the
subarc has nonempty interior in that neighbourhood, hence in the ambient
space.

Choose open neighbourhoods $U,V$ of $x,y$ whose traces on $P$ are
disjoint. This is possible because the arc is embedded. The regular
open set $\operatorname{int}\overline U$ contains $x$. If it contained
$y$, then $V\cap\operatorname{int}\overline U$ would contain an open
nonempty subset of the ambient space lying on $P$. This subset must
meet $U$, contradicting disjointness of the traces. $\blacksquare$
