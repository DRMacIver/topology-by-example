---
name: When a free product of fundamental groups is abelian
kind: general
concerns: {properties: [path-connected, abelian-fundamental-group, simply-connected]}
status: lean
lean: TopologyByExample.FreeProductGroup.abelian
---
## Statement

Let $X,Y,Z$ be path connected spaces with respective points $x,y,z$
and suppose
$$
\pi_1(Z,z)\cong\pi_1(X,x)\ast\pi_1(Y,y).
$$
Then $Z$ has [abelian fundamental group](../properties/abelian-fundamental-group.md)
if and only if one of $X,Y$ is [simply connected](../properties/simply-connected.md)
and the other has abelian fundamental group.

## Proof

*One factor is trivial and the other abelian.* The free product
is the other factor, so it is abelian. A change of basepoint by a
path gives isomorphic fundamental groups throughout $Z$.

*The free product is abelian.* Write $G,H$ for the two factors.
Elements of the free product have unique reduced words, in which
the letters are nonidentity elements, alternately from $G$ and
$H$. Indeed, to multiply on the left by a letter, prepend it if
the word is empty or starts in the other factor. Otherwise multiply
it into the first letter and delete that letter if the product is
the identity. Within each factor these operations compose according
to its multiplication, so they give an action of the free product
on reduced words. A reduced word acting on the empty word gives
itself. This proves uniqueness, and existence follows by combining
letters.

If $a\in G$ and $b\in H$ are both nonidentity, $ab$ and $ba$
are different reduced words. Thus one factor is trivial and the
other, being the whole free product, is abelian. Path connectedness
gives the conclusion at every basepoint. $\blacksquare$
