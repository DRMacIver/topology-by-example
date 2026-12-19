---
name: Polish countable dense homogeneous spaces with a cut point
kind: characterisation
hypotheses: [completely-metrizable, separable, countable-dense-homogeneous, has-cut-point]
spaces: [real-line]
status: lean
lean: TopologyByExample.PolishSpaces.cdh_cutPoint_real
---
## Statement

Every [Polish](../properties/polish.md)
[countable dense homogeneous](../properties/countable-dense-homogeneous.md)
space with a [cut point](../properties/has-cut-point.md) is homeomorphic
to the [real line](../spaces/real-line/index.md).

## Proof

Let $X$ be such a space. It is connected, so it has no isolated points.
Its [homeomorphism orbits are open](separable-cdh-implies-open-orbits.md),
hence it is homogeneous and every point is a cut point. We use three
consequences of countable dense homogeneity. The pointwise stabiliser of
a finite set $F$ can [move any other point into any countable dense set](cdh-finite-stabiliser-countable-sets.md),
has [open orbits off $F$](cdh-finite-stabiliser-invariant-sets.md), and
therefore acts [transitively along connected sets disjoint from $F$](cdh-finite-stabiliser-connected-sets.md).

**Two sides.** If $X\setminus\{p\}$ splits into two open parts, adjoining
$p$ to either part makes it connected. Indeed, a separation would leave
a nonempty piece away from $p$ clopen in $X$.

Suppose $X\setminus\{p\}$ splits into three nonempty open sets $A,B,C$.
Fix one point in each and move $p$ by a homeomorphism $g$ fixing those
three points, using a countable dense set missing $p$. Say $g(p)\in A$.
Then $g^{-1}(B\cup C\cup\{p\})$ is connected and misses $p$, yet meets
both $B$ and $C$. This contradiction shows that each puncture has exactly
two open connected sides.

**Betweenness.** Given distinct $x,y$, choose $b$ on the side of $y$
opposite $x$. This side together with $y$ is connected and misses $x$.
Move $b$ to $y$ while fixing $x$. The image of $y$ separates $x$ from
$y$, so the set $L$ of all such separators is nonempty. Both $L$ and
$M=X\setminus(L\cup\{x,y\})$ are open by invariance under the stabiliser
of $x,y$.

Among any three distinct points one separates the other two. To see this,
take $z\in M$ and $p\in L$. Write $A,B$ for the sides of $p$ containing
$x,y$ respectively, interchanging the names of $x,y$ if needed so that
$z\in A$. The disjoint open sets $M\cap A$ and $L\cup B$ cover
$X\setminus\{x\}$ and separate $z$ from $y$. Thus $x$ separates them.

Orient the two sides at a fixed point as left and right. At a point on
the right, call its side containing the fixed point left, and conversely
on the other side. This gives a linear order with exactly those sides as
open rays. Indeed, for two points on the same side of the fixed point,
one separates the other from the fixed point, and the two alternatives
are exclusive since either side together with its endpoint is connected.
Write $x<y$ if $x$ lies in the left side $L_y$ of $y$.
If $x<y<z$, then $z$ is on the right of $y$. The connected set
$L_y\cup\{y\}$ misses $z$ and contains $y$, so lies in $L_z$. Hence $x<z$.

**Recovering the topology.** Write $Y$ for the same set with its order
topology. The identity $e:X\to Y$ is continuous, so $Y$ is connected.
A connected linear order has the least upper bound property, hence compact
closed bounded intervals. Thus $Y$ is locally compact Hausdorff and Baire.
Each self-homeomorphism of $X$ permutes the sides of punctures, so acts
by a homeomorphism of $Y$ as well.

Every nonempty open set of $X$ has nonmeagre image in $Y$, since countably
many translates cover $X$ by homogeneity and the Lindelöf property. For each
member $U$ of a countable base of $X$, the image $e(\overline U)$ is Borel
by Lusin–Souslin. It differs from some open $V_U$ by a meagre set. In fact
$V_U\subseteq e(\overline U)$, since the excess has open preimage in $X$
and is meagre. Outside the union of the exceptional sets, $e^{-1}$ is
continuous. Indeed, given a neighbourhood of $e^{-1}(y)$ choose $U$
containing this point with closure in the neighbourhood. Then $V_U$ is a
neighbourhood of $y$ mapping back inside it. Such a point of continuity
exists by the Baire property, and homogeneity transports continuity to
every point.

Thus $X$ has the order topology. The
[characterisation of the real line](connected-separable-lots-homogeneous-nontrivial-characterisation.md)
now applies. $\blacksquare$
