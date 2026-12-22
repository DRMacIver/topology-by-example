# A locally connected perfectly normal compactum with no paths between fibres

**Status.** Formalised under CH in [TwistedDisk.lean](../lean/TopologyByExample/Spaces/TwistedDisk.lean).
The results are `exists_disk`, `exists_over_sphere`, and `not_tree_implication`.
The last takes CH and the absence of a binary Souslin tree as hypotheses.
Jensen's joint consistency result is an external input. This concerns the
proposed implication from failure of local path connectedness to the existence
of a Suslin tree in the setting of Volume 1.

**Claim.** Under CH there is a compact, connected, locally connected,
perfectly normal Hausdorff space mapping onto the two-sphere such that
its path components are exactly the fibres, each a point or a circle, and
both kinds occur. In particular the space is not locally path connected.

We vary the direction coordinate in the Filippov construction by a rotation
depending continuously on the positive distance from the centre. Different
centres may use completely different functions. For background on the
untwisted construction see [Kunen, *Locally Connected HL Compacta*, §2](https://arxiv.org/abs/0808.2795).

## Choosing the rotations

Write $D$ for the closed unit disk in the complex plane. By CH enumerate
all closed subsets $F_\alpha$ of $D$ and all nonconstant continuous maps
$g_\alpha:[0,1]\to D$ for $\alpha<\omega_1$. There are at most continuum
many of each by second countability and determination on a countable dense
set, respectively.

At stage $\alpha$ choose a fresh interior point $p=p_\alpha$ as follows.
If the image of $g_\alpha$ meets the open disk, choose $p$ in that image,
different from $g_\alpha(0)$. There are continuum many choices since distance
from an interior image point takes all values in a nontrivial interval
starting at zero. Otherwise choose any fresh interior point. In either case
avoid all isolated points of every $F_\beta$ for $\beta\le\alpha$. This
excludes only countably many points, as does freshness.

Choose a continuous $u_p:(0,2]\to S^1$ and put
$$
d_p(q)=u_p(|q-p|)\frac{q-p}{|q-p|}\qquad(q\ne p).
$$
We impose the following conditions.

1. For each $\beta\le\alpha$ with $p\in F_\beta$, every point of $S^1$
   is a cluster value of $d_p$ along $F_\beta\setminus\{p\}$ at $p$.
2. If $p$ was chosen on the path, write $t$ for its first hitting time.
   Then $d_p(g_\alpha(s))$ has both $1$ and $-1$ as cluster values as
   $s$ tends to $t$ from below.

For (1) request a visit to each member of a countable base of nonempty
open arcs, infinitely often for each pair of set and arc. For (2) request
each sign infinitely often. Interleave these countably many requests.
At step $n\ge1$ choose a witness $q$ with positive radius $r_n=|q-p|<1/n$
strictly smaller than all earlier radii. For (1) use nonisolation in the
specified closed set. For (2) take $q=g_\alpha(s)$ with $t-1/n<s<t$,
using continuity and first hitting. Prescribe the rotation at $r_n$ that
sends the ordinary direction to the requested value. Interpolate on successive
closed radial intervals by paths in the circle and extend constantly above
the first radius. The only possible accumulation of the prescribed radii
is zero, outside the domain. Empty lists allow a constant rotation.

The [Lean construction](../lean/TopologyByExample/Theorems/TwistedDisk/Selection.lean)
allows the centre to be an isolated point of an earlier closed set and
omits that test. This still loses only countably many centres per closed set.
It also allows the centre to be the starting point of a path. Instead of
using the first hit, [the obstruction](../lean/TopologyByExample/Theorems/TwistedDisk/Block.lean)
uses a boundary point of the set of hitting times. Images of shrinking
time windows there are additional tests of type (1). The same rotation
now obstructs every continuous choice of direction on the given path,
including when the path pauses at the centre.

## The space

Put $E=\{p_\alpha:\alpha<\omega_1\}$ and take
$$
X=\{(q,z)\in D\times(S^1)^E:\ \forall p\in E,\ q\ne p\Rightarrow z_p=d_p(q)\}.
$$
Each coordinate condition is closed since violations form an open set.
Thus $X$ is compact Hausdorff. Its projection $\pi$ onto $D$ has circle
fibres at $E$ and singleton fibres elsewhere. The inverse image of any
connected subset is connected. Indeed the restricted projection is still
closed onto that subset, and a separation would project to two disjoint
relatively closed sets covering it, since the fibres are connected.

Away from $E$ the inverse images of small relative disks form a neighbourhood
base by continuity of the finitely many coordinates in any basic open set.
Over $p\in E$ the same reasoning leaves only the $p$ coordinate to control.
Use neighbourhoods
$$
\{(q,z)\in X: |q-p|<r,\ z_p\in A\},
$$
where $A$ is an open arc about the specified coordinate and the radius
keeps the disk inside the interior of $D$. The projection is the union of
$\{p\}$ with the continuous image of $(0,r)\times A$ under
$(s,a)\mapsto p+s\,u_p(s)^{-1}a$. This is connected since $p$ is in the
closure of that image. The part over the punctured sector is connected by
the projection argument, and every point over $p$ in the neighbourhood
is in its closure. Indeed keep $a$ fixed at that point's coordinate and
let $s$ decrease to zero. All other coordinates converge by continuity
away from their own centres. This proves local connectedness, and also
shows that no fibre has interior.

## Perfect normality

For closed $H\subseteq X$, compactness gives $\pi H=F_\beta$ for some
$\beta$. Whenever $\alpha\ge\beta$ and $p_\alpha\in F_\beta$, the entire
fibre over $p_\alpha$ belongs to $H$. For any desired coordinate take
points of $F_\beta$ approaching $p_\alpha$ with directions converging to
that coordinate by (1), and lift them arbitrarily into $H$. All the other
coordinates converge automatically, so the desired point belongs to $H$.

Consequently $H$ is saturated for the projection retaining the disk and
only the coordinates $p_\alpha$ with $\alpha<\beta$. Indeed, only over
later centres can that projection identify two distinct points, and there
$H$ contains the entire fibre or misses it. Its image is compact in a
metrizable countable product, hence a closed $G_\delta$. Pulling back shows
that $H$ is a $G_\delta$. Compact Hausdorff normality finishes the proof.

## Paths and the boundary

For a path with nonconstant projection meeting the open disk, apply (2)
at the stage enumerating that projection. Its continuous $p$ coordinate
would have two distinct left cluster values at the first hit, which is
impossible. This argument also applies to paths with pauses.

Thus every path is either inside one fibre or contained in the boundary
$B=\pi^{-1}(\partial D)$, which is itself a circle since the restriction
of $\pi$ is a continuous bijection from a compact space to a Hausdorff
space. Already $X$ is connected and not path connected, hence not locally
path connected. It contains nonconstant paths and so has the behaviour
required for combination 1016 of Volume 1. Nonmetrizability follows from
Hahn–Mazurkiewicz.

For the stronger statement in the claim, collapse $B$ to one point.
The quotient $Y=X/B$ is compact Hausdorff and maps onto
$D/\partial D\cong S^2$. It is locally connected since components of the
inverse image of an open set are open and saturated for the quotient
(the collapsed set is connected). It is perfectly normal since the
preimage of each open set is a countable union of closed sets and their
images are closed in $Y$. All centres survive and the collapsed point
has singleton fibre. If a path in $Y$ had nonconstant projection, its
projection would take two different values off the collapsed point on
some closed subinterval avoiding that point. Indeed, on each component
of the open set of times away from the collapsed point, a constant
projection would preclude any boundary time by continuity. Lift the
subinterval via the homeomorphism off $B$ to contradict the disk argument.
All fibres are path connected, proving the claim.

## Consequence

Jensen's consistency theorem gives CH together with no Suslin trees
(see [this account, §4](https://rntay.com/files/forcing-suslin.pdf#page=25)).
Thus, relative to consistency of ZFC, failure of local path connectedness
under these hypotheses does not imply a Suslin tree. The following transfer observations are informal. The disk also
supplies a starting point for the usual cone, sum and blow-up constructions
for 681, 687, 696, 1025, 1238 and 1461. This gives an alternative conditional
witness, not a ZFC witness or a nonexistence model. The argument does not
address the totally path-disconnected combinations 1019 and 1464.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
