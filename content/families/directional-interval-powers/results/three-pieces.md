---
name: 'Embedding a path in three pieces'
status: lean
lean: TopologyByExample.DirectionalInterval.embedding_three
order: 6
---
## Statement

Let $p,q,r$ be consecutive paths in $X$. Suppose $h:X\to Y$ and
$g:X\to Z$ are continuous and $Y$ is Hausdorff. Suppose each of
$hp,hq,hr$ is injective, and successive projected paths meet only
at their common endpoint. If $g$ maps the images of $p$ and $r$
into disjoint closed sets $U,V$ respectively, the concatenation
is an embedding.

## Proof

The projection $h$ separates points within each consecutive pair of
pieces, and $g$ distinguishes the two outer pieces. Thus the whole
path is injective.

Take a closed set of times and split it at the two joins. The image
of each part under the path followed by $h$ is compact and hence
closed in $Y$. For the middle part, pulling that closed set back by
$h$ recovers the desired image within the path, since $h$ distinguishes
the middle piece from both neighbours except at the joins. For the
first part intersect the pullback also with $g^{-1}(U)$ to exclude
the last piece. For the last part use $g^{-1}(V)$ to exclude the
first. The union of these three relatively closed sets is the
image of the given closed set of times. $\blacksquare$
