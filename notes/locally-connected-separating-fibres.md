# Separating fibres and paths in locally connected compacta

**Research note, 18 December 2026.** These are informal deductions from the
[literature review](locally-connected-compacta-literature.md). The
[open-colouring lemma](../lean/TopologyByExample/Theorems/OpenColouringFibres.lean)
used below has been checked in Lean. The arguments in this note have not.
They give special cases and a necessary condition for a counterexample.
They leave the eleven [Volume 1 profiles](compact-locally-connected-frontier.md)
unchanged.

Throughout, $X$ is a locally connected, perfectly normal compact Hausdorff
space. Its open sets are countable unions of compact sets, so it is
hereditarily Lindelöf. A monotone map in this note is a continuous
surjection with connected fibres. All the quotient spaces are Hausdorff.

## The conclusions

* **Under OCA**, $w(X)\leq\aleph_1$. Here OCA means the open graph
  dichotomy with a countable cover in its second alternative.
* **In ZFC**, a separable locally connected Suslinian continuum is locally
  path connected. So is a separable locally connected perfectly normal
  Aronszajn compactum in the sense of Hart and Kunen.
* **Under OCA and $\mathsf{MA}_{\aleph_1}$**, if local path connectedness
  fails, one can find arbitrarily fine monotone metrizable quotients in
  which the exceptional points are all individually non-locally-separating,
  yet a compact nowhere dense set of them locally separates. One can take
  this set to be the overlap of the images of two disjoint closed sets.
  It is necessarily uncountable.

Here arbitrarily fine means that any countable list of continuous real
functions on $X$ factors through one such quotient. A subset locally
separates a space if removing it disconnects some connected open set.
An exceptional point is a point of the quotient with a non-singleton fibre.

## 1. Building a sequence that detects every fibre

Every countable list can be extended to one defining a monotone metrizable
quotient. For a countable base of the current image, add functions whose
cozero sets are the components of the inverse images of basic open sets.
There are only countably many such components, as they are open and $X$
is hereditarily Lindelöf. Repeat countably often. If a final fibre were
disconnected, disjoint open sets separating its two compact parts would
together contain the preimage of a basic neighbourhood of the image
point, by compactness. This neighbourhood can be taken from a finite
stage. The component test at the next stage gives a contradiction.

In each case build increasing countable coordinate families for
$\alpha<\omega_1$ and write $p_\alpha:X\to Y_\alpha$ for
the corresponding maps onto their images. At limits take unions of lists.
The fibres are intersections of nested compact connected sets. Require
that at each successor

$$
p_{\alpha+1}\text{ is nonconstant on each nontrivial fibre of }p_\alpha.
\tag{1}
$$

With countably many exceptional points, separate one pair per fibre.
We need the exceptional set countable at the countable limit stages
used below. Merely knowing this at successor stages would leave a gap.

For Suslinian $X$ every monotone quotient has the property, since its
nontrivial fibres are disjoint nondegenerate subcontinua. For a
Hart–Kunen Aronszajn compactum use their club of countable projections
with countably many exceptions, intersected with the club giving
monotone projections. To see the latter club directly, start from an
embedding into a cube of weight $\aleph_1$, enlarge a countable initial
segment to include coordinates determining the component tests above,
and iterate to a countable limit. Each real function depends on countably
many coordinates by compactness. Monotonicity is closed under increasing
limits. Condition (1) can then be imposed by passing to a further club.

Under OCA there is no countability assumption on the exceptions. The
[three-patch result](compact-locally-connected-frontier.md#metric-projections-under-oca)
gives countably many pairs $A_n,B_n$ of disjoint closed subsets of $X$ with

$$
E_\alpha=\{y:|p_\alpha^{-1}(y)|>1\}
=\bigcup_n \big(p_\alpha[A_n]\cap p_\alpha[B_n]\big).
\tag{2}
$$

Add functions separating $A_n$ and $B_n$ for all $n$, then make the new
quotient monotone. This gives (1).

**Weight bound.** The diagonal map using all $\omega_1$ stages is injective.
Otherwise, two distinct points share a nontrivial fibre at every stage.
The fibres through them strictly decrease at every successor by (1).
Their open complements cover their union with no countable subcover,
contradicting hereditary Lindelöfness. Compactness now gives an embedding
into a cube of weight at most $\aleph_1$. The point of this argument is
that there is no initial weight assumption. It does not force any one
countable stage to be injective.

## 2. Removing individual separating fibres

Suppose $X$ is separable. Under $\mathsf{MA}_{\aleph_1}$ this follows
from first countability and the countable chain condition, by
[Todorčević, Theorem 2.2](https://www.math.utoronto.ca/~stevo/Todorcevic_Structure5.pdf#page=3).
Fix a countable dense set $D$. Include functions isolating each of its
points as a zero set in the first projection. Thus every nontrivial
fibre misses $D$, and the image of $D$ is dense at every stage.

**Claim.** For a closed unbounded set of countable limit stages $\delta$,
no point of $E_\delta$ locally separates $Y_\delta$.

First fix a connected open subset $W\subset X$ saturated at some stage
$\alpha_0$, and distinct $a,b\in D\cap W$. At later stages call a
nontrivial fibre $F\subset W$ a cut if $a,b$ are in different components
of $W\setminus F$. All such components are open by local connectedness.
Each component has relative closure meeting $F$, since otherwise it
would be clopen in $W$. Its union with $F$ is therefore connected.
Write $A_F,B_F$ for the components containing $a,b$.

Three observations bound the stages at which cuts can occur.

1. **Third components disappear.** For disjoint cuts $F,G$, connectedness
   puts $G$ in one component of $W\setminus F$. If that were a third
   component then $A_F\cup F\cup B_F$ would connect $a,b$ off $G$.
   Thus, interchanging them if necessary, $G\subset B_F$ and
   $F\subset A_G$. Indeed $A_F\cup F$ is connected and misses $G$.
   For any third component $C$ of $W\setminus F$, the connected set
   $C\cup F$ then lies in $A_G$. Consequently a fixed $d\in D\cap W$
   can lie in a third component for only pairwise intersecting cuts.
   Fibres at different stages are nested or disjoint. These cuts
   therefore form a chain, strictly decreasing with stage by (1).
   Hereditary Lindelöfness bounds its stages below $\omega_1$. Every
   third component contains a member of $D$, so one countable bound
   works for all third components.

2. **A two-sided cut has no two disjoint descendant cuts.** Suppose
   $W\setminus F=A_F\cup B_F$ and $P,Q\subset F$ are disjoint cuts.
   Order them so $P\subset A_Q$ and $Q\subset B_P$. Then
   $A_Q\cap B_P$ is nonempty, since $A_Q$ is open and contains $P$,
   which meets the relative closure of $B_P$. This open intersection
   misses $A_F$ and $B_F$, since $A_F\subset A_P$ and
   $B_F\subset B_Q$. That would give $F$ nonempty interior, impossible
   since $F$ misses $D$.

3. **Only countably many cuts can survive one refinement.** Fix a stage
   $\alpha\geq\alpha_0$. Consider the cuts $F$ at this stage containing
   a cut $P_F$ at stage $\alpha+1$. Take $x_F\in F\setminus P_F$ by
   (1). The component $C_F$ of $W\setminus P_F$ containing $x_F$ is
   saturated for $p_{\alpha+1}$, by connectedness of its fibres. Its
   image is open. Choose a basic open set containing $p_{\alpha+1}(x_F)$
   inside this image. Record also whether $C_F$ contains $a$, contains
   $b$, or contains neither. Two different such $F,G$ cannot have
   identical records. Indeed order them so $G\subset B_F$ and
   $F\subset A_G$. Then $G\subset B_{P_F}$ and $F\subset A_{P_G}$.
   A common basic open set forces $C_F=B_{P_F}$ and $C_G=A_{P_G}$,
   different records. There are only countably many records.

Take $\alpha$ beyond the bound in observation 1. A cut at any stage
later than $\alpha+1$ has cut ancestors at both $\alpha$ and $\alpha+1$.
Enlarging the removed fibre preserves separation since $a,b$ remain
outside it, and $W$ is saturated. By observation 3 there are only
countably many possible ancestors at $\alpha$, and by observation 2
the descendants of each form one chain. Hereditary Lindelöfness again
bounds the stages. This proves eventual absence of cuts for $W,a,b$.

To pass to local separation, choose at each stage a countable base of
connected open sets in $Y_\alpha$. These spaces are locally connected
because they are quotient images of a compact locally connected space.
The preimages of connected sets under closed monotone maps are connected.
Apply the preceding bound to each pulled-back basic set and each pair
from $D$ in it. Take countable limit ordinals $\delta$ closed under the
resulting bound function on earlier stages. These form a club, by
countable iteration. The pulled-back earlier bases give a connected open
base at $\delta$. If removing an exceptional point disconnects a connected
open set, each of its complementary components accumulates at that point.
A smaller basic neighbourhood inside the open set therefore still sees
two sides. Their preimages contain witnesses in $D$, contradicting the
bound. This proves the claim.

## 3. Crossing an open set

Fix a connected open $U\subset X$ and distinct $s,t\in U$. Include in
the initial list a cozero test for $U$ and zero tests isolating $s,t$.
Use a stage $\delta$ from the club. Write $p=p_\delta$, $Y=Y_\delta$,
$V=p[U]$, $E=E_\delta$. Then $V$ is open and connected, $U=p^{-1}(V)$,
and the endpoints have singleton fibres. The compact metrizable locally
connected space $Y$ is locally path connected by Hahn–Mazurkiewicz.

The space of paths in $V$ with endpoints $p(s),p(t)$ is nonempty and
Polish. Indeed it is an open subspace of the closed endpoint slice of
$C([0,1],Y)$ in the uniform topology. For a relatively closed nowhere
dense $H\subset V$ missing both endpoints, paths missing $H$ form an open
set. They are dense exactly when $H$ does not locally separate $V$.

For sufficiency, subdivide a given path so each piece lies in a small
connected open set. Choose new intermediate vertices off $H$ in successive
overlaps and keep the two endpoints. Each small open set minus $H$ is
connected, open and locally path connected, hence path connected. Join
the new vertices there. For necessity, if $W\setminus H$ is disconnected
for some connected open $W\subset V$, insist a path visit two different
components and stay in $W$ between the visits. These are nonempty open
requirements, using two fixed visiting times. This is a relative version
of the $Z_1$ approximation argument discussed in the review.

**Countable exceptions.** Apply Baire category to the singletons in
$E\cap V$, none locally separating by §2. A path avoiding them lifts
by the continuous inverse over the singleton locus, since $p$ is closed.
Hence every connected open $U$ is path connected, as required.

**General OCA case.** If $s,t$ cannot be joined in $U$, every projected
path hits $E$. The closed sets in (2) are nowhere dense since they miss
$p[D]$. By Baire category, one overlap locally separates $V$. It cannot
be countable, since the preceding avoidance argument works for any
countable set of exceptional points. In fact it contains a Cantor set,
by the perfect set theorem for uncountable compact metric spaces. This
last assertion says nothing about whether that Cantor set separates.

Consequently a counterexample under OCA and $\mathsf{MA}_{\aleph_1}$
needs a collective separation phenomenon. At one of these stages,
uncountably many distinct fibres must meet the same two disjoint closed
patches. The conclusion holds however many functions were specified at
the start. It also holds for any choice of the covering triples allowed
by the open-colouring lemma.

**How many fibres must cause trouble?** In fact uncountably many
$y\in E\cap V$ have the following property. There is a countably
infinite set in $p^{-1}(y)$ such that, for any two distinct members and
any disjoint closed neighbourhoods $A,B$ of them in $X$ contained in
$U$, the overlap $p[A]\cap p[B]$ locally separates $V$.

To see this, call a pair in a fibre good if it admits such neighbourhoods
whose overlap does not locally separate $V$. Whenever three points
form three good pairs, intersect the two neighbourhoods chosen at each
point. This gives a single disjoint triple with three avoidable overlaps.
Shrinking preserves avoidance, by the path criterion above. Apply the
open-colouring cover lemma just to the centres admitting such a triple.
They are covered by countably many avoidable closed sets. If only
countably many other centres remained, their singletons could also be
avoided by §2. Baire would then give a lift, a contradiction. In each of
the remaining fibres choose countably many distinct points, possible by
connectedness. Infinite Ramsey gives an infinite set with every pair
bad, since there is no good triangle. The neighbourhoods can be restricted
to lie over any prescribed open neighbourhood of the centre.

**Why a single stage is insufficient.** Map the box
$[-1,1]\times[0,1]^2$ by $(r,s,t)\mapsto(r,s,|r|t)$. This is an
irreducible monotone map onto its image. Its exceptional set is the
segment $\{(0,s,0):0\leq s\leq1\}$. No individual point of this
segment locally separates. Small product neighbourhoods in the image
remain path connected after deleting that point, since one can vary
$s$ before crossing from $r<0$ to $r>0$. Yet for any two distinct
points of the same exceptional fibre, the projected overlap of any
two disjoint closed neighbourhoods contains a relative neighbourhood
of their centre in the segment, by varying $s$ at the two fixed heights
$t$. The overlap is contained in the segment by injectivity elsewhere.
It separates a small open neighbourhood into the two sides of $r=0$.
Thus even the infinite-pair condition holds along a whole interval
although the original box is locally path connected. Adding the single
coordinate $t$ resolves every fibre here.

## 4. What a forcing proof would need

Continue with the two marked points and $U$. Write $P_\alpha$ for the
corresponding Polish path space in $p_\alpha[U]$ and $r^\beta_\alpha$
for postcomposition with the bonding map, for $\alpha\le\beta$.

**Dense range is automatic.** Subdivide a path downstairs into small
connected open sets as before. Lift intermediate vertices in successive
overlaps. The preimages upstairs are open and connected by monotonicity,
hence path connected. Join the lifts there. This approximates the original
path uniformly while keeping its endpoints. At countable limits the
path space is the inverse limit of the earlier path spaces, also
topologically. This follows by mapping into the product, using compactness
of the parameter interval and saturation of $U$.

**A sufficient condition.** Suppose at stationarily many countable
limits $\delta$ every $r^\beta_\delta$ for $\beta>\delta$ is
category-preserving. In other words, the image of each nonempty open
set is somewhere dense, as in [Melleray, Definition 2.7](https://math.univ-lyon1.fr/~melleray/GenericExtensions.pdf#page=4).
Then $\mathsf{MA}_{\aleph_1}$ supplies a path in $U$.

Use conditions $(\alpha,O)$ for nonempty basic open $O\subset P_\alpha$.
A stronger condition is at the same or a later stage and its open set
projects inside the previous one. Compatibility amounts to nonempty
intersection after pulling back to the later stage. To prove the countable
chain condition, fix a maximal antichain. Choose for each condition one
compatible antichain member. There is a club of limits $\delta$ at which
all choices for conditions below $\delta$ were made below $\delta$,
since each stage has a countable base. Pick such a $\delta$ satisfying
the hypothesis. The union of pullbacks of the earlier antichain opens
is dense open in $P_\delta$ by the inverse limit topology and dense range.
Every later open projects to a set meeting this union, so the antichain
is contained in the countably many earlier stages.

For each $\alpha$ fix a compatible complete metric on $P_\alpha$. Require
for each $\alpha,n$ that a condition be at stage at least $\alpha$ and
project to a set of diameter less than $2^{-n}$ there. These requirements
are dense by continuity and dense range. A filter meeting them gives a
unique limit in each complete metric, by taking the closures of the
projected filter sets from that stage onwards. Continuity makes the limits
compatible. The diagonal embedding of §1 then gives a continuous path in
$X$, lying in $U$ by saturation.

**A test that fails.** Even a single irreducible monotone map of Peano
continua need not induce a category-preserving map on paths. Collapse
the interior horizontal segment $[-1,1]\times\{0\}$ in the square
$[-2,2]^2$ to $o$. The quotient is compact metric and locally connected.
The punctured neighbourhoods of $o$ coming from thin open tubes about
the segment are connected, so $o$ does not locally separate. For endpoints
$(0,\pm 1/2)$, paths avoiding $o$ are dense open downstairs. Upstairs
there is a nonempty open set of paths staying in $(-1,1)^2$. They all
cross the segment. Their projections lie in a closed nowhere dense set.

If instead the **whole** horizontal cross-section is collapsed, every
path between the two sides hits the collapsed point, although the square
is path connected. A downstairs path approaching the collapsed point
from two different locations on the segment has no lift with that
parametrisation. These examples separate three tasks, finding a path,
lifting a given path, and preserving generic paths.

The useful question is whether compactness, hereditary Lindelöfness and
open colouring control such failures **across stages**. A single bad
bonding map cannot decide this. A counterexample to local path
connectedness under the two axioms would force failure of the sufficient
condition on a club, in addition to the uncountable separating overlaps
of §3.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
