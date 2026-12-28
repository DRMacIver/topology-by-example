---
name: Regular $G_\delta$-diagonals in thin level cones
kind: transfer
operator: thin-level-cone
rule: iff-all
property: regular-gdelta-diagonal
status: lean
lean: TopologyByExample.LevelCone.regularGDeltaDiagonal_iff
---
## Statement

The [thin level cone](../operators/thin-level-cone.md) over $X$
has a [regular $G_\delta$-diagonal](../properties/regular-gdelta-diagonal.md)
if and only if $X$ does.

## Proof

Write $S$ for the space of levels, $C$ for the cone and $p$ for its
apex. The product $X\times S$ is open in $C$. Each slice
$X\times\{s\}$ is a copy of $X$, so the condition
[passes from the cone to $X$](continuous-injections-regular-gdelta-diagonal.md).

Conversely suppose $X$ has a regular $G_\delta$-diagonal. Both $S$ and
the cone $C_1$ over a singleton are second countable and Urysohn,
by the [base](thin-level-cone-bases.md) and
[separation properties](thin-level-cone-separation.md) of the cone.
Their deleted squares are second countable, hence Lindelöf, so
[both have regular $G_\delta$-diagonals](urysohn-lindelof-deleted-square-imply-regular-gdelta-diagonal.md).
So does the [product](product-regular-gdelta-diagonal.md) $X\times S$.

The projection $C\to C_1$ forgets the $X$ coordinate and sends $p$
to the apex. It is continuous since it pulls tails back to tails.
Pull back a defining family of open diagonal neighbourhoods from
$C_1^2$ to $C^2$. The closures of these preimages already exclude
each pair with just one coordinate equal to $p$.

Now take a defining family $U_n$ in the square of the open product.
For each $n,m$ add to our family in $C^2$ the open diagonal neighbourhood
$$
U_n\cup(T_m\times T_m),
$$
where $T_m$ is the apex and all levels at least $2m$. Given two distinct
points of the open product, some $U_n$ misses their pair even in its
closure, since closure restricts to subspaces. For sufficiently large
$m$ the first point lies outside $\overline{T_m}$, since points at
finite levels have neighbourhoods of bounded level. Thus the enlarged
family separates every off-diagonal pair. $\blacksquare$
