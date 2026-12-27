---
name: Torsion in a free product of fundamental groups
kind: general
concerns: {properties: [path-connected, torsion-free-fundamental-group]}
status: lean
lean: TopologyByExample.FreeProductGroup.torsionFree
---
## Statement

Let $X,Y,Z$ be path connected spaces with respective points $x,y,z$
and suppose
$$
\pi_1(Z,z)\cong\pi_1(X,x)\ast\pi_1(Y,y).
$$
Then $Z$ has [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md)
if and only if both $X$ and $Y$ do.

## Proof

*Both factors are torsion-free.* Conjugate a nonidentity element
of the free product to an element whose
[reduced word](free-product-abelian-fundamental-group.md) is as
short as possible. A word of length one has infinite order by
hypothesis. In a longer word the first and last letters must come
from different factors. Otherwise conjugation moving the first
letter to the end would allow the two letters to combine, shortening
the word. Every positive power is therefore a nonempty reduced
word, giving infinite order again.

*The free product is torsion-free.* Each factor embeds in it,
since killing the opposite factor gives a retraction. Subgroups
inherit torsion-freeness. In both directions a change of basepoint
along a path preserves the group up to isomorphism. $\blacksquare$
