# A Cantor tree for the two metrizable biconnected profiles

**Status.** Both ZFC profiles were verified in Lean on 18 December 2026.
See [the planar carrier](../lean/TopologyByExample/Theorems/CantorTree/Profiles.lean)
and [the complete amalgam](../lean/TopologyByExample/Theorems/CantorTree/Complete.lean)
for combinations 31 and 32 of Volume 1. The broader metrizability question
(TBE-OP-0700) already had a solution. Here the planar example also fails
complete metrizability, and the amalgam settles TBE-OP-1186. The complete example is
nonseparable. The question about a Polish example remains separate.

We construct a subspace $M$ of the planar bucket-handle continuum $K$ with a
countably infinite dense set $D$ having these properties.

1. Every two nondegenerate connected subsets of $M$ meet in $D$.
2. For every finite $P\subset D$ and nonconstant binary colouring of
   $D\setminus P$, some Cantor set in $M\setminus P$ has dense $D$-trace
   on which the colouring has no continuous binary extension to the Cantor set.
   In fact there is a point where both colours accumulate, allowing the point
   itself as a constant sequence of its colour.

The space $M$ gives the incomplete example. The complete metric amalgam of
[the earlier construction, §§4–5](connectedness-separation-study/conjecture-5-ch-counterexample.md)
uses just these two carrier properties. We give the application below.

The obstacle in running the earlier recursion for $\mathfrak c$ stages is
that ZFC does not rule out covering a Cantor set by fewer than $\mathfrak c$ nowhere dense sets.
We arrange for each point of $K$ outside $D$ to determine at most one
branch graph. On a suitable perfect set of potential witnesses for a separator,
each previously selected graph then costs at most one point. To keep the
same bound for previously selected Cantor witnesses we prepare their
perfect parts in advance.

## 1. A tree of compact sets in the strip

Use the embedding from [MillerPlaneContinuum](../lean/TopologyByExample/Theorems/MillerPlaneContinuum.lean).
In the open central strip the continuum is $C\times(-1,1)$, where $C$ is
the middle-thirds Cantor set. Write $R$ for being in the same composant.
We use the facts recalled in [the earlier construction, §3](connectedness-separation-study/conjecture-5-ch-counterexample.md).
The composants are dense, and $R$ is a countable union of closed symmetric
relations with nowhere dense sections. Indeed one can take the component
relations of the compact complements of basic open sets. Exclude the
composants of the countably many one-sided endpoints of $C$ when choosing
fresh points. Each vertical strip fibre belongs to one composant. The
longitudes of any meagre saturated $F_\sigma$ set form a meagre $F_\sigma$
in $C$, by taking the section at zero and using saturation.

A bundle is a compact subset of the strip homeomorphic over $C$ to
$C\times 2^\mathbb N$. Begin with a product of $C$ and a Cantor set of
heights in $(-1,1)$. All bundles in the construction are nowhere dense
in $K$. We build a countably branching tree of bundles $B_s$, nested under
extension of finite strings, together with a countable dense $R$-independent
set $D$ in $K$. Call points of $D$ in a bundle its pins. We require the following.

* The pins in every bundle project densely onto $C$.
* Each child has nowhere dense sections in the parent fibres. Distinct
  siblings meet only at pins. A bundle at depth $n>0$ has all its vertical
  diameters at most $2^{-n}$.
* For every finite set of pins of a parent there is a child containing
  them, avoiding any prescribed finite set of other pins of that parent.
  There are infinitely many such children. We may also require the child
  to lie inside any given relatively open set in the parent which contains
  the prescribed pins and projects onto $C$.

Here and below the open-set requirement can be restricted to finite unions
of basic clopen rectangles in parent coordinates. Compactness and the
clopen basis give a finite such refinement still covering the base and
the prescribed pins.

### Making a child

In parent coordinates the forbidden set is the union of the finitely many
older siblings and the finite exclusions. It is compact with nowhere dense
vertical sections. We may meet it at the prescribed pins only. Their
longitudes are distinct by independence. Choose a finite clopen partition
of the base separating their longitudes. Over each cell choose a small
clopen vertical cylinder, locally constant in the base, inside the requested
open set. At each prescribed point use a rectangle containing it. On the
remaining compact clopen part use rectangles missing the forbidden set.
This is possible by fibrewise nowhere density, compactness of the forbidden
set and clopen refinement. Take the rectangles sufficiently small for the
height bound in the original strip, by uniform continuity.

Now split each cylinder into two disjoint clopen subcylinders, leaving a
nonempty clopen gap, refining the horizontal partition as necessary. On a
cell with a prescribed point keep that point in the first subcylinder
and choose the second off the forbidden set. This works on a small clopen
neighbourhood of the prescribed longitude. On the rest of the cell both
subcylinders can miss the forbidden set. Make the horizontal and vertical
meshes tend to zero. Thus at every level the only rectangles allowed to
meet the forbidden set contain a prescribed point. Intersecting along
binary branches gives a continuous injection over the base from
$C\times 2^\mathbb N$, with compact image, containing the prescribed
points. The gaps give nowhere dense sections, and the shrinking exceptional
rectangles give exactly the required avoidance.

Interleave these child requests with requests for new pins in each bundle
over every basic horizontal window, and for new points in every basic
open subset of $K$. In a bundle pick a longitude outside the meagre set
of previously used and exceptional composants, then any point over it.
In an open subset of $K$ use the same avoidance in $K$. All requests are
countable, including repetitions. For example, in round $n$ process the
first $n$ coded requests whose node and point indices already exist,
numbering objects as they appear. Each child then has just finitely many
older siblings. A new point in a descendant is automatically a pin in
all its ancestors. This is why we choose the dense set and the tree together.

## 2. A monochromatic separating curve

A branch gives a continuous graph over $C$ by nested compactness and
shrinking fibre diameters. Indeed the compact intersection projects
bijectively onto $C$. Two different branch graphs can meet only in $D$.

Colour $D$ red and blue. There is a node $s$, a nonempty clopen window
$W$ in $C$ and a colour such that **in every descendant of $s$, pins of
that colour project densely in $W$**. If red has this property at the root
on all of $C$, use red. Otherwise some node has no red pin over a nonempty
clopen window. All its descendants have dense pins there, and all those
pins are blue.

Choose two children whose heights are strictly ordered and separated on
a smaller window. To do so use disjoint height neighbourhoods of two
points in one fibre and shrink the window by continuity, imposing no
height restrictions outside it. Shrink again to a nonempty basic Cantor
interval $V=C\cap[a,b]$ with $a,b$ outside $C$.

In either subtree build a branch. At step $n$ choose a fresh pin of the
specified colour in the current bundle over the $n$th basic subwindow of
$V$. Retain it and all earlier chosen pins in the next child. Exclude the
$n$th point of $D$ if it is in the current bundle and has the other colour.
There are at least two choices at every step, so in each subtree we get
$\mathfrak c$ branches. Each graph has dense pin longitudes in $V$, and
all its pins there have the prescribed colour. Any set of fewer than
$\mathfrak c$ points outside $D$ can be avoided, since each forbids at most
one branch per subtree.

Extend the chosen two graphs from $V$ to $[a,b]$ by linear interpolation
across gaps and constant extension at the ends. Close them with vertical
segments at $a,b$. The resulting simple closed curve $J$ has points of
$K$ strictly inside and outside, and meets $K$ only on the two restricted
graphs. We use only this monochromatic conclusion for a colouring.
It would be stronger to prescribe in advance which locally dense subset
of $D$ must supply all the pins.

## 3. Meeting a separator after fewer than continuum many choices

Fix a meagre saturated $F_\sigma$ set $A$ containing the exceptional and
seed composants. Also forbid fewer than $\mathfrak c$ additional composants
and fewer than $\mathfrak c$ curves from §2. Write $H$ for the points of
$K$ outside all these exclusions, with $D\setminus P$ added back, for a
finite $P\subset D$. We claim $H$ is connected.

By [the planar separator argument](../lean/TopologyByExample/Theorems/MillerGlobalSeparator.lean)
it suffices to meet every closed connected planar set $B$ separating $K$.
Indeed a separation of a dense subspace gives a compact planar separator
disjoint from it by comparing the distances to the two sides and cutting
off outside a large ball. Some component separates the chosen two points.
We may assume $B\cap D\subseteq P$.

We use the following elementary perfect-set observation. On a dense
$G_\delta$ subset $G$ of a nonempty clopen Cantor window, a countable
family of relatively closed nowhere dense relations in $G^2$ admits
$\mathfrak c$ points pairwise avoiding all the relations off the diagonal.
In a compatible complete metric split each of finitely many open cells
into two smaller ones with disjoint closures. Choose the centres jointly
so that every ordered pair of distinct centres misses the first $n$
relations at level $n$. Each constraint is dense open in the finite
product by openness of coordinate projections, and the diagonal can
also be avoided. Shrink the cells with closures inside their parents,
retaining these avoidances and making diameters tend to zero. Take the
limits on all binary branches.

Apply this observation to the closed pieces of $R$ on longitudes
(using height zero), outside the longitudes of $A$. Each section of each
piece is nowhere dense there, since a composant has meagre projection in
the strip. Thus there are continuum many distinct composants available.
Choose one avoiding all exclusions on composants. By connectedness and
density it meets $B$, say at $p$. Outside the open strip this point works.
Inside, use [the local continuum argument](../lean/TopologyByExample/Theorems/MillerFreshPoints.lean).
Boundary bumping gives a nondegenerate compact connected subset $L$ of
$B$ containing $p$ inside the strip, by cutting with a sufficiently small
closed ball. If vertical, it contains a segment in the chosen composant,
and each curve costs at most two points. Otherwise its horizontal projection
contains a nonempty clopen Cantor window $U$, since the longitude of $p$
is not a one-sided endpoint.

For $x\in U$ let $z(x)$ be the point of $L$ of least height over $x$.
This is a Borel map, since the height sublevel sets project from compact
sets. Work on a dense $G_\delta$ subset $G$ of $U$ missing the longitudes
of $A$ on which every test $z(x)\in B_s$ is relatively clopen. Such a set
exists because there are only countably many Borel tests. Each differs
from an open set by a meagre set, and we may remove those meagre sets
and the boundaries of the open sets. No $z(x)$ in this domain is a pin.

Include one more Borel test in the list, asking whether $z(x)$ belongs
to some bundle at every depth. Its truth set is then relatively clopen. At such a point the nodes are unique at each depth by the sibling
intersection condition. The resulting map to infinite strings is continuous
on its domain, since prefixes are read off by the bundle tests.

Consider the relatively closed relation on $G^2$ that both points have
codes and the codes coincide.

* If it has empty interior, add it to the closed pieces of $R$ in the
  perfect-set observation. We obtain continuum many distinct composants
  with each branch graph meeting the chosen points at most once, hence at most two points per curve. Thus
  fewer than continuum many excluded composants and curves cannot cover
  those points.
* Otherwise some nonempty relatively open patch has constant code.
  On this patch only that branch can interfere, since the selected points are not pins. For each clopen window
  where this branch was actually used in a previous curve, its graph over
  that window meets $B$ over a closed nowhere dense set of longitudes.
  Indeed an open patch of intersection would contain infinitely many
  pins by §2, whereas $B\cap D$ is finite. There are only countably many
  clopen windows. In a smaller nonempty basic window inside the ambient
  open patch, discard these countably many nowhere dense sets and apply
  the observation to $R$ alone. We again have continuum many distinct
  composants to choose from.

In both cases some $z(x)$ belongs to $H\cap B$. All cardinal subtractions
here discard at most a finite multiple of the number of previous choices
plus countably many points. No regularity assumption on $\mathfrak c$ is
involved.

## 4. Preparing the Cantor sets

For each $d\in D$ prepare a Cantor set $Q_d$ containing $d$, with dense
$D$-trace, independent for $R$ and with meagre $F_\sigma$ saturation.
Require its points outside $D$ to avoid the root bundle, the seed and
exceptional composants and the saturations of earlier $Q_e$. This is just
[relative Cantor extension, §1](connectedness-separation-study/conjecture-5-ch-counterexample.md)
with reserved set $\{d\}$ and a meagre $F_\sigma$ forbidden set. The
induction here has only countably many steps. In particular
$D\cup\bigcup_d Q_d$ is $R$-independent. Fix $A$ in §3 to be the union
of the seed and exceptional composants and all $R[Q_d]$.

Enumerate in $\mathfrak c$ stages both the finite-deletion colouring
requirements of property 2 and all binary colourings of $D$. At each stage
do the following.

1. Apply §3 with the previous curves and the composants of all earlier
   nonseed points $r$ selected in this step. The two colour classes of
   $D\setminus P$ have closures covering $H$ by density. They meet in
   $H$ by connectedness. Pick $r$ in their intersection. If $r$ is in
   $D\setminus P$ take a sequence of distinct points of the opposite
   colour tending to it. Otherwise take an interleaved sequence of
   distinct points of both colours tending to it. Call the sequence
   $d_n$, with all terms different from $r$.
2. Around each $d_n$ take a clopen neighbourhood in $Q_{d_n}$ missing
   $P$ and of diameter below $1/(n+1)$. Their union together with $r$
   is the desired Cantor set. It is compact since the pieces converge
   to $r$, has no isolated points, and has dense $D$-trace. It is
   $R$-independent, hence totally disconnected, since every connected
   subset with proper closure in $K$ lies in one composant and the set
   itself is a proper compact subset of $K$. Thus it is a Cantor space.
3. For the next colouring of all of $D$ choose a curve by §2 missing
   all nonseed $r$ selected so far, including the current one. All
   nonseed parts of the prepared $Q_d$ already miss the root bundle.
   Future nonseed $r$ will miss this curve by step 1.

Put $M=D\cup\bigcup_d Q_d\cup\{r\text{ selected in step 1}\}$.
The use of the same $Q_d$ in many witnesses is harmless. In particular
there is no stage at which we need to avoid an uncountable family of
meagre Cantor saturations.

## 5. The two profiles

The set $M$ is $R$-independent. Each $M\setminus P$ for finite $P\subset D$
is connected, since a separation would induce a nonconstant colouring of
its dense subset $D\setminus P$ contradicted by step 2. Every nondegenerate
connected subset is dense in $K$ by independence. If two such sets have
disjoint $D$-traces, colour the first trace red and its complement in $D$
blue. The curve chosen for this colouring meets $M$ only in a single
colour of $D$. Thus one of the two connected sets misses the curve,
although it meets both open sides by density. This contradiction proves
property 1.

Deleting any single point of $M$ leaves it connected. Indeed if the
puncture separated, adjoining the point to either side gives a proper
closed nondegenerate connected subset of $M$. A clopen part of that
subset missing the added point would be clopen in $M$. This contradicts
the density just proved. Consequently $M$ has no dispersion point.
It cannot be completely metrizable. A dense completely metrizable
subspace of $K$ would be a dense $G_\delta$, whereas in the open strip
$M$ meets each vertical fibre in at most one point. For each dense open
set in the strip, the longitudes on which its section meets a given
basic height interval form a dense open set. Intersecting these countably
many requirements gives a dense vertical section, a contradiction.
This gives combination 31.

For combination 32 use the thin Polish pieces and metric amalgam of
[§§4–5 of the complete metric construction](connectedness-separation-study/conjecture-5-ch-counterexample.md).
For clarity, a witness at a seed point supplies the opposite-colour
sequence for the one-sided port test. A witness outside $D$ supplies
both sequences for the two-sided test. In each case the Cantor set has
dense countable trace disjoint from $P$. Take infinitely many copies of
the corresponding piece, identifying ports with their labels in the
unit-discrete core $D$. Use the complete piece metrics dominating the
bounded carrier distance, with distinct ports at distance at least one.
The shortest-path metric is complete, since a Cauchy sequence approaching
the core converges to one port and a Cauchy sequence staying away from
it eventually lives in a single complete piece.

In a finite puncture, a nontrivial clopen partition colours the surviving
core nontrivially by the robust port transversal property. An untouched
copy testing that colouring contradicts the clopen trace property.
Thus every finite puncture is connected. The coordinate map to $M$ has
totally disconnected fibres and is one-to-one above $D$. Nondegenerate
connected sets therefore have nondegenerate connected images, meeting in
$D$ by property 1. They must meet upstairs as well. Taking continuum many
copies gives a nonseparable example. No conclusion about separable
completely metrizable examples follows.

## Interface with the existing Lean proof

The two carrier inputs correspond to `constructed_core_intersection` and
`exists_constructed_witness` in
[CompleteBiconnectedPart03](../lean/TopologyByExample/Theorems/CompleteBiconnectedPart03.lean).
The latter uses ColorWitness, which allows a constant sequence at $r$.
The new dense core is chosen jointly with the bundles, so the proof in
Complete.lean takes the core as a parameter.
In [CompleteBiconnectedPart07](../lean/TopologyByExample/Theorems/CompleteBiconnectedPart07.lean)
the first use of CH in exists_obstructing_parametrization is precisely
to obtain this Cantor witness. The strip trace laws and metric amalgam
are independent of that enumeration. The curve requirement of §2 is
indexed by binary colourings, since the old GoodTrace request
specifies a particular colour in advance.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
