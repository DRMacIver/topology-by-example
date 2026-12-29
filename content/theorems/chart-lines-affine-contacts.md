---
name: Affine coordinates where chart lines meet a planar set
kind: general
concerns: {properties: [compact, locally-n-euclidean, metrizable, totally-disconnected]}
status: lean
lean: TopologyByExample.FixedPointIndex.Stations.one_side
---
## Statement

Let $a,b:\mathbb R^3\to X$ be open embeddings into a metric space.
In coordinates $(s,z,w)$ let $K,D$ be [compact](../properties/compact.md)
subsets of the plane $w=0$, with only finitely many values of $s$ on
$K$. Let $O$ be open with
$$
 a(K)\cap b(D)\subseteq O\subseteq b(\mathbb R^3).
$$
For each $x$ with $a(x)\in O$, suppose there is a compactly
supported homeomorphism $H$ of $\mathbb R^3$ with $a=bH$ near $x$.

Given $\varepsilon>0$, there is a homeomorphism $G$ of $X$ supported
in a compact subset of $O$, moving every point by less than
$\varepsilon$, such that $b^{-1}Ga$ is affine on a neighbourhood
in $\mathbb R^3$ of each $x\in K$ with $Ga(x)\in b(D)$.

## Proof

First make the source set of contacts
[totally disconnected](../properties/totally-disconnected.md).
In the coordinates of $b$, translate by $(0,0,c)$ near
$D\cap b^{-1}(a(K))$, with support in a compact subset of
$b^{-1}(O)$. This is possible for all sufficiently small $c$ by
multiplying the translation vector by a fixed Lipschitz cutoff
equal to one on a neighbourhood of that compact set. When the
added term has Lipschitz constant less than one, the contraction
principle gives an inverse. Extend the motion by the identity
outside the chart, obtaining $T$. The displacement tends uniformly
to zero by uniform continuity on the compact support.

Choose $c$ different from the last coordinate of $b^{-1}a(x)$
whenever defined for $x\in K$ with rational $z$. There are only
countably many such $x$. For sufficiently small $c$, every
contact $a(x)=Tb(y)$ with $x\in K$, $y\in D$ occurs where the
translation is exact. Indeed, the image under $b$ of the compact
remainder of $D$ is disjoint from $a(K)$. Thus every such $x$
has irrational $z$. Replace $a$ by $T^{-1}a$. The compact set
$$
 C=K\cap a^{-1}(b(D))
$$
now has only singleton connected components, since both $s$ and
$z$ are constant on each component. All contacts are still in
$O$. The local models still exist there, by composing with the
coordinate restriction of $T^{-1}$.

A compact totally disconnected metric space has a clopen basis.
Partition $C$ into finitely many disjoint compact pieces, each
in an open set where a single model $H$ works and $K$ lies on
one line. Choose pairwise disjoint open neighbourhoods in $O$ of
their images under $a$. For each piece take a compact relative
neighbourhood $N$ in $K$ contained in its model domain, with
$a(N)$ in the assigned open neighbourhood.

The set $N$ lies on a line segment. Apply the
[affine edge theorem](three-dimensional-affine-edge.md) to $H$
on $N$, with support in a relatively compact open neighbourhood
of $H(N)$ whose closure maps under $b$ into the assigned open
set. The resulting correction in $b$ coordinates extends by the
identity to $X$. It can have arbitrarily small displacement, by
uniform continuity of $b$ on that closure. It gives the required
affine germs at all remaining contacts on $N$, since $D$ lies
in the plane.

The disjoint supports keep these corrections from affecting one
another. The complement in $K$ of the relative interiors of the
chosen neighbourhoods is compact and free of contacts, so small
enough corrections leave it free of contacts. Allowing less than
$\varepsilon/2$ for the preliminary motion and less than
$\varepsilon/2$ for the combined corrections proves the claim.
$\blacksquare$
