---
name: Locally finite closed covers for diagonal neighbourhoods in GO-spaces
kind: general
concerns:
  properties: [go-space, strongly-collectionwise-normal, shrinking]
status: lean
lean: TopologyByExample.OrderedShrinking.squares
---
## Statement

Let $R$ be a neighbourhood of the diagonal of a
[GO-space](../properties/go-space.md) $X$. The family $\mathcal U$
of all open sets $U$ with $U\times U\subseteq R$ admits a locally
finite closed shrinking. That is, one can choose closed
$F_U\subseteq U$ forming a locally finite cover of $X$.

## Proof

Every point is in a member of $\mathcal U$, by taking a square inside
an open rectangle around the corresponding diagonal point.
Use the [shrinking construction for GO-spaces](go-space-implies-shrinking.md),
with one change in the treatment of a tail.

Suppose $A$ is a closed tail with least element $c$, and for each
$y\in A$ some $U\in\mathcal U$ contains $[c,y]$. We claim that $A$
has a finite subcover. If $A$ has a greatest element this is immediate.
Otherwise put
$$
G=\bigcup_{y\in A}(c,y).
$$
Each pair of points of $G$ lies in one of these intervals, since
they are nested. Thus $G\times G\subseteq R$, so $G$ itself belongs
to $\mathcal U$. It covers all of $A$ except $c$. Adding a member
containing $c$ suffices. We may therefore use finite shrinking on
this tail too. In the opposite direction reverse the order.

In each finite shrinking only finitely many sets need be nonempty.
When combining shrinkings on a locally finite closed cover, first
intersect each contribution with the closed piece it covers. The
combined shrinking is locally finite. Indeed, near any point only
finitely many pieces can contribute, and we can restrict the
neighbourhood further so that in each of those pieces only finitely
many indices contribute. This applies to the consecutive intervals,
the two halves of each class, and finally the open partition into
classes. $\blacksquare$
