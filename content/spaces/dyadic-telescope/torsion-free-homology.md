---
value: true
status: lean
lean: TopologyByExample.DyadicTelescope.torsionFree
---
## Proof

The attaching map has degree two. Indeed, $-w$ has precisely the two
preimages $w$ and $-w$. The tangent maps there are $-2I$ and $2I$,
respectively. The orientations of the tangent hyperplane at opposite
poles are opposite, so both local degrees are $+1$.

Every singular cycle is supported in a [finite stage](simply-connected.md)
$T_n$, since its finitely many simplices have compact images. It therefore
represents a class coming from the sphere at height $n$. This leaves
only degree five to consider among positive degrees.

If a class from that sphere dies in the telescope, a bounding chain
witnesses this in some $T_m$ with $m\ge n$. Retraction to the sphere
at height $m$ applies $f^{m-n}$ to the original sphere. In degree five
this multiplies by $2^{m-n}$, which is injective on $\mathbb Z$.
Hence the image of each sphere is infinite cyclic. Every degree-five
class belongs to such a subgroup, and degree zero is also torsion-free.
$\blacksquare$
