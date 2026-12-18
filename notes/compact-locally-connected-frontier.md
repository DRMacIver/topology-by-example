# Eleven compact locally connected profiles in Volume 1

**Status.** Research note, 18 December 2026. The three closed patch argument
and the resulting restriction on connected fibres are
[verified in Lean](../lean/TopologyByExample/Theorems/OpenColouringFibres.lean).
The grouping and further reductions below are informal deductions. No
profile changes status.

## Four existence assertions

Let $K$ range over nonmetrizable compact Hausdorff locally connected
perfectly normal continua. The numbers refer to the [Volume 1
table](../monographs/01-separation-connectedness-covering/generated/appendix_combinations.tex).

| Assertion | Extra requirement on $K$ | Equivalent profiles |
| --- | --- | --- |
| A | Every path is constant | 1019, 1464 |
| B | $K$ is not path connected | 681, 1016 |
| C | $K$ is not locally path connected | 687, 696, 1025, 1238, 1461 |
| D | $K$ is locally path connected | 1028, 1467 |

Each equivalence concerns existence within any fixed model of ZFC.
A implies B and B implies C.

**Forward directions.** Use the [operators of Volume 1](../monographs/01-separation-connectedness-covering/chapters/06_operators.tex).
A nondegenerate Hausdorff locally connected continuum contains disjoint
nondegenerate connected sets, by choosing disjoint connected open
neighbourhoods of two points. This excludes biconnectedness and a
dispersion point. Complete regularity separates two points by a real
function, excluding strong connectedness in the sense of the study.

* A gives 1019 directly and the sum of two copies gives 1464.
* In B take the product with the unit interval to add a nonconstant
  path while preserving failure of path connectedness by projection.
  This gives 1016. The loop blow-up gives 681.
* In C the uniform cone gives 1025. It is arc connected but fails local
  path connectedness by the product neighbourhoods away from the apex.
  The tail and loop blow-ups give 687 and 696 respectively. The sum of
  the cone and the interval gives 1461 and its loop blow-up gives 1238.
* D gives 1028 directly and its sum with an interval gives 1467.
  Connected locally path-connected spaces are path connected, and in
  Hausdorff spaces paths between distinct points can be reduced to arcs.

**Reverse directions.** For the four spaces failing $T_0$ first identify
points with identical neighbourhoods. The quotient is Hausdorff by
regularity and preserves compactness, perfect normality, connectedness,
path connectedness, local connectedness and local path connectedness in
both directions. Every open set is saturated and a path downstairs can be
lifted by arbitrary choices of representatives with prescribed lifts of its
endpoints. See the [quotient lemmas](../lean/TopologyByExample/Operators/KolmogorovQuotient.lean).
All four quotients fail local path connectedness, ruling out metrizability
by compactness, local connectedness and Hahn–Mazurkiewicz. The quotient
in 681 still fails path connectedness.

For disconnected spaces the components are clopen, so compactness leaves
only finitely many. For 1464 or 1467 take a nonmetrizable component. For
1461 and the quotient of 1238 take one failing local path connectedness,
again implying nonmetrizability. The remaining connected Hausdorff cases
have the required properties directly.

By the same finite component argument, the disjunction C or D is equivalent
to a counterexample to the metrizability assertion in TBE-OP-0399.
One model excluding all eleven would settle that consistency question.
Separate exclusion models need not do so.

## Metric projections under OCA

Let $f:X\to Y$ be a closed map from a regular Hausdorff space of countable
spread to a separable metric space. Under the Open Colouring Axiom,
if every fibre is preconnected, then
$$
E=\{y:\lvert f^{-1}(y)\rvert>1\}
$$
is $F_\sigma$. This is the complement formulation of
`OpenColouring.isGδ_trivial_fibres`. Compact perfectly normal Hausdorff
spaces have countable spread since every open set is a countable union
of compact sets, giving hereditary Lindelöfness.

The proof uses the three-neighbourhood idea from [Kunen, *Locally Connected
HL Compacta*, §4](https://arxiv.org/abs/0808.2795). Over each $y\in E$
choose three pairwise disjoint closed patches $A_y^k$, $k=0,1,2$,
with interiors meeting the fibre. A nontrivial connected Hausdorff fibre
has at least three points. Put $F_y^k=f[A_y^k]$ and let $H_y$ be the union
of the three pairwise intersections of these closed images. Then
$y\in H_y\subseteq E$.

For fixed $k$, code $y$ by its position and the list of basic open sets
disjoint from $F_y^k$. The codes lie in a separable metric space.
The relation
$$
z\notin F_y^k\quad\text{and}\quad y\notin F_z^k
$$
is open on pairs of codes. An uncountable clique would give an uncountable
discrete subset of $X$ by selecting one point over each $y$ in the
specified interior. Hence OCA gives a countable cover by independent
sets. Take the common refinement of the three covers.

In any one class $T$, each pair $y,z$ has $z\in H_y$ or $y\in H_z$
by the pigeonhole principle. Choose a countable dense $D\subseteq T$.
Either the $H_d$ for $d\in D$ cover $T$ or there is a point $y\in T$
omitted by all of them. Then $D\subseteq H_y$, so $T\subseteq H_y$ by
closedness. This proves the assertion.

In fact for any set of centres and any such triples, even without
connected fibres, countably many overlaps cover all centres. If each
overlap meets the set of centres in only countably many points, that
set must therefore be countable. The [disk](twisted-disk.md) and
[pseudo-arc](twisted-pseudo-arc.md) constructions have singleton overlaps.
Changing the twisting functions cannot evade this obstruction.

## Consequences for a candidate

Every locally connected perfectly normal compact Hausdorff $X$ admits
arbitrarily fine metrizable quotients with connected fibres, in the sense
that any countable family of continuous real functions factors through
one. Start with the map to the countable product of the ranges. For a
countable open base of the image take the components of the inverse
images. They are open, with only countably many for each basic set, and
each is a cozero set by perfect normality. Add the corresponding countably
many functions and repeat countably often. Two points of a fibre of the
final diagonal map lie in the same component at every such test. If the
fibre were disconnected, separate its two closed pieces by disjoint open
sets. By compactness the inverse image of some basic neighbourhood of its
image lies inside their union. This test is available at a finite stage,
contradicting the component property.

For nonmetrizable $X$ no such map is injective. Under OCA, countably
many continuous functions suffice to detect simultaneously all its
nontrivial fibres. For each of the countably many selected triples
choose functions separating each pair of patches by normality. On every
nontrivial fibre some such function is nonconstant. Thus one can refine
the map to another metrizable quotient distinguishing at least two points
in every old nontrivial fibre.

For weight $\aleph_1$ take an increasing chain of these countable
coordinate sets of length $\omega_1$, including eventually every member
of a point-separating family. At each stage the singleton locus in the
compact metric image is $G_\delta$ by the theorem, hence Polish.
The projection restricts to a homeomorphism over it by closedness.
The corresponding Polish subspaces of $X$ increase and cover $X$,
since every point is a $G_\delta$ and compactness lets one isolate
it using countably many coordinates. In case A these Polish subspaces
must all be totally path disconnected. Compare [Hart and Kunen,
*Aronszajn Compacta*, §3](https://arxiv.org/abs/0806.4499) for a
related exhaustion when there are only countably many exceptional
fibres per stage.

The missing step is to force termination at a countable stage. A
nontrivial fibre at a countable limit can lie in strictly larger fibres
at every preceding stage. Detecting some pair in each of them need not
separate the surviving pair. Nor can one treat the increasing cover by
$G_\delta$ sets as an open cover or a cover by closed sets.

Even an increasing $\omega_1$-cover by zero-dimensional Polish subspaces
without a countable subcover can occur in the unit interval. Take a
[Hausdorff gap](https://pi.math.cornell.edu/~ismythe/Set_theory_projections.pdf#page=8)
$(A_\alpha,B_\alpha)$ in the almost-inclusion order on subsets of
$\mathbb N$, with the lower sequence increasing, the upper decreasing
and no common interpolant. In Cantor space the sets
$$
T_\alpha=\{a:A_\alpha\subseteq^*a\subseteq^* B_\alpha\}
$$
are decreasing, nonempty and $F_\sigma$ with empty intersection.
Indeed one can impose literal inclusions past a fixed integer and take
the union over integers. Each $T_\alpha$ is dense by finite changes.
Under the binary-expansion surjection onto the unit interval their
images remain dense and $F_\sigma$ by compactness. Their intersection
is still empty because each point has at most two expansions and the
sets decrease. The complements are the claimed Polish subspaces, with
a clopen base obtained by using endpoints in the dense omitted set.
A successful argument therefore needs additional structure of the
quotient maps.

## A further obstruction from Martin's axiom

There is a stronger necessary condition. Assume OCA and
$\mathsf{MA}_{\aleph_1}$. If $X$ is a nonmetrizable compact Hausdorff
locally connected perfectly normal space, **every nonmetrizable closed
subset of $X$ contains uncountably many pairwise disjoint nonmetrizable
compact subsets**. Local connectedness of the closed subset is not needed.

Here is an informal proof. Fix such a closed subset $F$. In the construction
of connected-fibre projections include a function having $F$ as zero set
at the very first stage. Recursively form an increasing chain of countable
families of coordinates indexed by $\alpha<\omega_1$. At each successor
stage separate a pair of points in $F$ still identified at the preceding
stage. Such a pair exists by nonmetrizability. At limits take unions.
Fibres at limits are intersections of nested compact connected sets.

Let $Z$ be the image of $F$ in the product of all coordinates so chosen.
It is nonmetrizable, since otherwise countably many of these coordinates
would distinguish all its points by second countability off the diagonal.
Those coordinates would be bounded in the chain. Each projection $p_\alpha$
of $Z$ to its countable stage has connected fibres. Indeed a fibre in
$X$ through any point of $F$ lies entirely in $F$ by the initial zero
test, and maps onto the corresponding fibre in $Z$. Also $Z$ is compact
Hausdorff and hereditarily Lindelöf as a continuous image of $F$.

Write $R_\alpha$ for the points in $Z$ lying in nontrivial fibres of
$p_\alpha$. These sets decrease, and each is a countable union of closed
subsets by the open-colouring result. Their intersection is empty since
each singleton is a $G_\delta$ in $Z$ and hence determined by countably
many coordinates. More generally **every closed subset** $K$ of $Z$ is
saturated at a countable stage. For each member of a countable open
presentation of $K$, cover $K$ by finitely many basic cylinders inside
that member. Collect their coordinates. In particular if $K$ is metrizable
then for some $\alpha$ it misses $R_\alpha$, by additionally separating
the points of $K$ with countably many coordinates.

Order the nonmetrizable compact subsets of $Z$ by inclusion, smaller
meaning stronger. For each $\alpha$ the conditions contained in $R_\alpha$
are dense. Otherwise, for some condition $K$, each closed piece of
$R_\alpha$ meets $K$ in a metrizable compactum. Choose countably many
coordinates distinguishing all pairs within each such intersection.
Include also the coordinates of $p_\alpha$ and the countably many
coordinates saturating each intersection. The resulting map is injective
on $K$, a contradiction.

If the order were ccc, Martin's axiom would give a filter meeting all
these dense sets. Compactness would give a point in every $R_\alpha$,
which is impossible. Thus there is an uncountable antichain. Its members
have pairwise metrizable intersections. Enumerate $\omega_1$ of them.
For each member choose a stage so late that all its intersections with
earlier members miss the corresponding $R_\alpha$, possible by the
countable bound above. By density shrink that member to a nonmetrizable
compact subset inside $R_\alpha$. The resulting family is disjoint.
Pulling it back to $F$ proves the assertion, since the continuous
Hausdorff image of a compact metric space is metrizable.

Thus a counterexample under these axioms would have this disjointness
property inside every closed nonmetrizable part, including the members
of the disjoint family themselves. Countable spread alone controls
disjoint *open* sets and discrete subspaces. Nothing in this argument
turns the compact sets into either of those.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
