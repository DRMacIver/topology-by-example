# Continuing the forcing experiments

[PR 2483](https://github.com/DRMacIver/topology-by-example/pull/2483)
continues [PR 2209](https://github.com/DRMacIver/topology-by-example/pull/2209)
at `7a7871fdfc`. The main library includes the branch transfer for 1S,
the narrow validity proofs and both 6BQ models. The theorem table
records their simultaneous conclusions.

## What has been checked

Read the [property key](../universe-properties.md) and [101-row matrix](matrix.md).
The unit of the first question is one exact profile and one further property.

| Conclusion | Count | Required evidence |
|---|---:|---|
| Implied | 108 | The profile and the opposite sign violate checked rules |
| Refuted | 491 | The profile and the positive sign violate checked rules |
| Independent | 411 | Two models of the same exact profile with opposite signs |
| One sign known | 259 | A model for just one sign |
| Neither sign known | 145 | No witness recorded for either sign |

Of the **1,010 of 1,414** questions settled here, 1,009 have answers without a
large cardinal assumption. With a Souslin tree and large tower number, the
positive witnesses to A and B use a supercompact cardinal. There is an
[unconditional negative witness to A](#keeping-a-tower-and-changing-the-tree).
The [column counts](../universe-properties.md#the-state-of-the-calculation)
show where the 404 gaps are. A fresh model in a column with one sign known
is useful precisely when it supplies the missing sign or additional joint information.

The broader [SAT calculation](basis.md) gives 225 prime implicates on the
27 variables and a minimum equivalent set of 50 clauses. They admit 47,360
total assignments. Twenty-four have a single simultaneous model witness so
far. The clause computation and projection are external to Lean. The
Lean checks cover the original statements used as input. The
[implication audit](../universe-implications.md) and
[equation search](../universe-functions.md) keep informal evidence separate.

Of the 182 [directed implications](pairs.md) between distinct further
properties, two hold, nineteen models refute 175 and five remain undecided.
The implications are $F ⇒ J$ via $E$, and [$F ⇒ Hp$](first-countable.md).
The latter rules out 1,792 assignments that remained possible after the
case $\mathfrak b>\aleph_1$.
The [covering algebra](label-covers.md) separates $K$ from $L$ and the
[capturing compactum](conditional.md#n-without-a-or-b-under-gch) separates $N$ from $B$.
Under either CH or GCH [all 20 directions](conditional.md) between the five
properties with variable values have answers. Among the forty possible
[signed pairs](conditional.md#joint-values-under-gch), two are excluded
and thirty-five have witnesses. A point iteration with free bits gives
$N,A,B,Hp$ simultaneously. At [large tower number](conditional.md#large-tower-number),
$A ⇒ B$ follows even without $J$, excluding 280 further assignments. An additional
[argument from countable spread](conditional.md#separability-and-countable-spread)
gives $K ∧ L ⇒ B$ under $2^{\aleph_1}>\mathfrak c$, excluding 324
assignments on the 27 properties. A [joint model](free-branches.md)
satisfies all three hypotheses, with $A,J,N$ as well. Two
[variants](free-branches.md#keeping-a-small-bounding-number) with
$\mathfrak b=\aleph_1$ give $L,A,B,J,N$ and $¬K$ for
`realised_bigFamilies_cohen_noTree_power` and `realised_narrow_noTree_power`.
The [finite support variant](free-branches.md#small-splitting-and-large-bounding)
gives $L,¬A,¬B,¬N$ in `realised_hechler_noTree_power` and
`realised_narrow_noTree_power`. Thus both signs of $B$ occur in each.
A [different iteration](free-qset.md) gives $L$ in `realised_hechler_qset_noTree`,
where the covered node construction gives $¬L$. The [moving branch](orbit.md)
gives $L$ with $¬A$ in `realised_tower_qset_noTree`. Again the covered node
construction gives $¬L$ in that profile.
[Labelled towers](labelled-towers.md) give $¬J$ at the same cardinal values
with either choice of the Souslin hypothesis. In the absence of Souslin
trees they also give $L$, witnessing $¬C,L,¬J$ in a single extension.
The [permutation tower](orbit.md#permuting-the-promises) gives $¬Tr$
in those two profiles. Its model without Souslin trees witnesses $¬C,L,¬Tr$.

A [diagonal automorphism](orbit.md#a-diagonal-automorphism) gives $¬Tr$
in the profile `realised_qset_tree`, with a small nonmeagre set.

A [forest with countable traces](#countable-traces-in-the-power-gap) gives
$¬Tr$ with a small nonmeagre set, no Souslin trees and $\mathfrak c<2^{\aleph_1}$.

The [same forest preparation](covered-forests.md) gives $¬L$ in four profiles with
$\operatorname{cov}(\mathcal M)=\operatorname{non}(\mathcal M)=\mathfrak c$.
Using [sorted orders](covered-forests.md#refined-splitting) gives $¬B$ in two profiles.
In one of them the construction also gives $¬Tr$.

## Reproduce the calculation

Use the pinned toolchain and cached Mathlib as in [the Lean guide](../../../docs/agents/lean.md).
Run these from the repository root. On a fresh checkout fetch the Mathlib
cache before building. On a machine with limited resources run the Lean
build, lint and catalogue checks sequentially. Choose local lint targets within
the [import budget](../../../docs/agents/lean.md). The example
below checks the tree construction. CI covers the full change.

```sh
uv sync
(cd lean && lake exe cache get && lake build --wfail)
(cd lean && lake lint -- --no-build TopologyByExample.Forcing.SelfTree.Model)
uv run python -m topology_by_example.catalogue universe-profiles universe-interpretations universe-rules universe-joint
uv run python -m topology_by_example.universes matrix
uv run python -m topology_by_example.universes matrix --summary
uv run python -m topology_by_example.universes matrix --row realised_all_large_noTree --csv
uv run python -m topology_by_example.universes matrix --full --csv
uv run python -m topology_by_example.universes basis
uv run python -m topology_by_example.universes pairs --csv
uv run python -m topology_by_example.universes pairs --assume GCH
uv run python -m topology_by_example.universes pairs --assume GCH --signed
uv run python -m topology_by_example.universes pairs --conditions
uv run python -m topology_by_example.universes implications --level lean
uv run pytest tests/test_universe_rows.py -n 0
```

Expect 101 exact profile claims, 106 interpretation claims, 344 signed
rules and 1,108 joint model claims. Each record must use the same existential
witness for all of its signs. In [the theorem table](../universe-theorems.yaml)
use `profiles` with Boolean arguments for a family and `project` for a
projection within the existential. Preserve the ground hypotheses. See
[verification](../../../docs/verification.md) for what the checker elaborates.
The [matrix code](../../../src/topology_by_example/universe_matrix.py)
returns a derivation or the named witnesses. Regenerate the displayed matrix
after a change and review any counts that change. In particular, an allowable
completion of a partial record gives no new witness.

## Forcing interfaces worth reusing

* Keep the certified description of an iterand separate from the property
  needed in the extension. `Iterand.exists_spec_of_property` and
  `TreePoset.Uniform.of_sentence` package the choices. Use
  `Preservation/Power.lean` for the common ccc cardinal arithmetic.
  [CaptureResult](../../../lean/TopologyByExample/Forcing/Capture/Models/Result.lean)
  retains the intermediate model, so [joint applications](../../../lean/TopologyByExample/Forcing/Capture/Models/Joint.lean)
  can read several facts from the same construction.
* Split the ground recursion from the combinatorics of a single stage.
  [StageData](../../../lean/TopologyByExample/Forcing/MeasuredModel/Stage.lean)
  has constructors `exists_cover` and `exists_stageData`.
  [exists_isBase_of](../../../lean/TopologyByExample/Forcing/MeasuredModel/Ground.lean)
  runs the recursion with a definable stage predicate and the proof of
  eventual avoidance. `exists_isBase_few` gives the old individual slalom
  bound to uniformising towers. Requiring it of every base would prevent
  using the tagged slaloms below.
* Use [table_row_of_rate](../../../lean/TopologyByExample/Forcing/TestSystems/TableRow.lean)
  for weighted tests. The [decisive step](../../../lean/TopologyByExample/Forcing/MeasuredQSet/Decisive.lean)
  works for every finitely decisive order. Its Silver instance is
  `MeasuredQSet.oneStepR_finitelyDecisive (Silver.silver_finitelyDecisive hw) he hi hJ hz`.
  Avoid copying a separate fusion or table proof for each order.
* Consult the [research notes](research.md) for earlier constructions,
  including the separation, compact point, covering and uniformising tower
  arguments. Check the actual declarations before following older plans.

## Constructions

### Compact L-spaces with ladder uniformisation

In 11 and 11P, take the plain S and power S profiles. In all four, the
[random models](../../../lean/TopologyByExample/Forcing/OmegaOneRandom/Separation.lean)
and their [successor versions](../../../lean/TopologyByExample/Forcing/SuccessorRandom/Rows.lean)
give the separation principle, hence $F$ and $Hp$. For the other sign, the
[forest construction](../universe-principles/l-fails-lean-plan.md#8-the-forest-iteration)
gives $CL$ and $UL$ in the same model. A compact L-space gives Lindelöf cones
($LC$), and $UL$ together with $LC$ refutes $Hp$. Thus the assertion that every
completely normal Corson compactum is hereditarily paracompact is independent
in each of these profiles.

Each of the two Lean theorems covers both the plain S and the power S profile.
[Promises](../../../lean/TopologyByExample/Forcing/ForestSystems/NoPartition.lean)
give 11. [Wide trees](../../../lean/TopologyByExample/Forcing/ForestSystems/PartitionRows.lean)
preserve a closed partition for 11P. The same models also refute $L$.
Its positive sign remains open in these four profiles.

### Four principles in one iteration

The [joint iteration](../../../lean/TopologyByExample/Forcing/ThinSets/Joint/Result.lean)
gives FP, SQ, TI and PP simultaneously. All four hold for both power choices
in 1, 2B, 3, 4, 5, 6B, 7, 8, 9, 10, 11, 11P, 12 and 12P without Souslin
trees or uncountable $Q$-sets. The four principles give N and A. These
profiles have J, so B follows as well. In 1, 2B, 5 and 6B we have Hu, and
A with TI then gives K. In particular, the Mathias and Cohen iteration with
large $2^{\aleph_1}$ witnesses X, K and ¬Al together.

The ground model can have more than $\aleph_2$ subsets of $\omega_1$.
Consequently it would not suffice to assign a separate stage to each
relation. Instead each limit starts a block handling the whole current
collection. The [thin-set order](../../../lean/TopologyByExample/Forcing/ThinSets/Joint/Stage.lean)
uses countable sets of pairs, with a thin projection at each relation.
The [omitted-point order](../../../lean/TopologyByExample/Forcing/JointPoints/Stage.lean)
uses tuples of representatives. A countable family of basic open sets
depends on countably many coordinates. On these coordinates a diagonal
subsequence argument supplies a cluster point. This is what makes the
maximal family of small open sets closed under countable covers of
basic opens. The omitted-point step works without CH.

[Reflection and the last collapse](../../../lean/TopologyByExample/Forcing/ThinSets/Joint/Iteration.lean)
give the principles in the final model. In the
[Miller case](../../../lean/TopologyByExample/Forcing/FarRelationRows/JointRows.lean)
the same model also supplies the grouping, approximation, hitting and
reaping properties. The [splitting Miller iteration](../../../lean/TopologyByExample/Forcing/JointFar/Miller.lean)
handles $\mathfrak s=\mathfrak b=\aleph_1 < \mathfrak d$ and
$\operatorname{non}(\mathcal M)>\aleph_1$ in 9.
The two choices of the power set are checked separately.

### Refined splitting in 1S

The [branch argument](branch-limits.md) proves refined splitting in
1S and 5S. The same family of theorems supplies C2 and RS for
`realised_all_large_noTree` and `realised_hechler_noTree`.
RS implies TS and hence the negative sign for B. A different model
with free sequences witnesses B in each profile.

### Trivial automorphisms in 6BQ and 9Q

[Slotted](../../../lean/TopologyByExample/Forcing/AutomorphismModels/Silver/Slotted.lean)
proves `BranchingTower.exists_qSet_measured_automorphismsInduced bc sh`.
All four models have an uncountable $Q$-set, $2^{\aleph_1}=\mathfrak c=\aleph_2$,
AI, US, ¬MR and ¬HS. The first argument chooses Laver stages
and Borel's conjecture in 6BQ, or Miller stages and $\mathfrak b=\aleph_1$
in 9Q. The second selects Souslin's hypothesis. When it holds, TI, FP and SQ
also hold in the same model.

| `bc` | `sh` | Exact profile | Some joint consequences |
|---|---|---|---|
| true | false | `realised_qSet_measured` | J, Tr |
| true | true | `realised_qSet_measured_noSouslin` | J, Tr, A, B, K |
| false | false | `realised_qSet_splitting` | J, Tr, ¬K |
| false | true | `realised_qSet_splitting_noSouslin` | J, Tr, A, B, ¬K |

The [construction](research.md#one-schedule-for-6bq-and-9q) finishes the
[6BQ plan](../universe-principles/tr-cell6BQ-lean-plan.md). Three steps can be reused.

* [Ground](../../../lean/TopologyByExample/Forcing/MeasuredModel/Slots/Ground.lean)
  supplies a base with tagged slaloms.
  [Separation](../../../lean/TopologyByExample/Forcing/MeasuredModel/Slots/Separation.lean)
  gives a second use of its digits. In
  [Escape](../../../lean/TopologyByExample/Forcing/MeasuredModel/Slots/Escape.lean)
  every splitting task preserves escapes.
* [Preservation](../../../lean/TopologyByExample/Forcing/MeasuredModel/Slots/Preservation.lean)
  supplies the value tests at every stage. By
  [avoidance](../../../lean/TopologyByExample/Forcing/SuppliedRates/Avoiding.lean)
  the ground family eventually avoids every narrow slalom in each intermediate
  model. The [narrow guard](narrow-valid.md) suffices for the measured posets.
* [Result](../../../lean/TopologyByExample/Forcing/MeasuredModel/Slots/Result.lean)
  extracts the exact profile, continuum and failure of small hitting
  subfamilies. The [iteration lemmas](../../../lean/TopologyByExample/Forcing/CreatureModel/Iteration.lean)
  `last_model_of_avoiding` and `last_model_of_rows` isolate what is needed of
  the intermediate models. Neither requires localization by the measured tree order.

### Trivial automorphisms in 4Q

[SlottedUnsplit](../../../lean/TopologyByExample/Forcing/AutomorphismModels/Silver/SlottedUnsplit.lean)
gives AI, US, ¬MR and ¬HS for `realised_qSet_unsplit` and
`realised_qSet_unsplit_noSouslin`. Both have $2^{\aleph_1}=\mathfrak c=\aleph_2$.
The second model also gives TI, FP and SQ. The
[point tests](research.md#point-tests-with-a-large-splitting-number)
permit unsplit reals at arbitrarily late stages. Thus Tr and J hold
together in both profiles. The pointed families below give ¬Tr with J.

### Inseparable steps in 4Q and 9Q

[Filled pointed families](../../../lean/TopologyByExample/Forcing/MergingFamilies/Models.lean)
use the same separated ground. Here the iteration localizes below a
fixed bound. The resulting LB gives ¬Tr. The two choices of splitting
number and the two choices about Souslin trees all give US, hence J.
When there are no Souslin trees, FP and SQ give A and, together with J, give B. In
particular both signs of Tr occur **with J** in each 9Q profile.

### Small hitting and supported splitting

In the [Hechler models](../../../lean/TopologyByExample/Forcing/HechlerSplitting/HechlerModels.lean)
supported splitting gives ¬B. The same iteration satisfies the small
hitting principle and has large bounding number, hence gives Al.

The [preservation argument](../../../lean/TopologyByExample/Forcing/FiniteHitting/Iteration.lean)
uses countably many tests from an intermediate model. At a limit,
approximate a new infinite set by the sets of integers still possible
after each restriction of the generic filter. Every integer outside
the set is excluded at some stage. A countable bound on the tests
for these approximations suffices. Reflecting the choices of witnesses
for an $\omega$-hitting family to an earlier stage then gives a
subfamily of size at most $\aleph_1$ that still hits every countable
sequence of infinite sets.

### Al without J

The [long iteration](../../../lean/TopologyByExample/Forcing/LongHitting/Model.lean)
gives $Al$ and $¬J$ in a single model with $\mathfrak b=\mathfrak c=\aleph_3$.
It preserves a $\sigma$-centred NSV tower and gives weak separation.
Together with $\mathfrak b>\aleph_1$ these witnesses refute $J$.

For $Al$ one can [weaken the bound on hitting subfamilies](../../../lean/TopologyByExample/Theorems/HittingPrinciples.lean).
It suffices that each $\omega$-hitting family of infinite subsets of the
integers have a hitting subfamily of size less than $\mathfrak b$.
The [selection argument](../../../lean/TopologyByExample/Theorems/AlphaHitting.lean)
can then dominate all its associated functions at once.

In the iteration of length $\omega_3$ every proper initial segment has
at most $\aleph_2$ reals. Given an $\omega$-hitting family in the final
extension, close an ordinal of uncountable cofinality under the stages
needed to find witnesses for sequences present earlier. The members
of the family appearing by that ordinal hit all the sequences there.
The [countable tests](../../../lean/TopologyByExample/Forcing/LongHitting/Tests.lean)
reduce a sequence in the final model to one at that stage. Thus the
chosen subfamily still works and has size at most $\aleph_2$.

### Thin sets with a large tower number

When $\mathfrak t>\aleph_1$, both $\mathfrak p$ and $\mathfrak b$ are
larger than $\aleph_1$. For a family of rows containing their own
indices, these bounds give [two of the thin set conditions](../../../lean/TopologyByExample/Theorems/ThinSets/Towers.lean).
It remains to find a countable part of each uncountable set that is
outside the ideal generated by the rows.

* [Perfect normality](../../../lean/TopologyByExample/Theorems/ThinSets/Perfect.lean)
  uses the traces of closed neighbourhoods on a right-separated family.
  A countable dense subset of each uncountable part works. The uncountable
  thin set given by TI would be discrete, contradicting hereditary
  separability. This proves K even without assuming compactness.
* For the [free or bounded dichotomy](../../../lean/TopologyByExample/Theorems/ThinSets/Free.lean)
  use the earlier neighbours of each ordinal together with that ordinal.
  On a thin set, greedy colouring gives an uncountable free set.
  If the remaining condition fails, there is an uncountable set all
  of whose countable subsets have finite row covers. A single finite
  bound suffices for the covers of finite parts. Taking an
  [ultrafilter on the finite parts](../../../lean/TopologyByExample/Theorems/ThinSets/Covers.lean)
  reduces the bound to one on an uncountable subset. Adjoin an extra
  point above the given finite set before taking the covering row to
  get a strict bound. Thus C and TI give FB and hence L.

### K and L without Hp

The [marked tree model](../../../lean/TopologyByExample/Forcing/MarkedTree/Model.lean)
has the thin set principle and $\mathfrak t>\aleph_1$, giving $K$ and $L$
by the preceding argument. The same model contains a completely normal
Corson compactum with an open subspace that is not paracompact.

The [tree labels](../../../lean/TopologyByExample/Theorems/MarkedTree/Principle.lean)
are injections $t_e:e\to\mathbb N$ for countable ordinals $e$, ordered by
extension. Mark $i<e$ when all smaller values than $t_e(i)$ in the range
occur before $i$. For every set $A$ of heights there is a club $D$ such
that at each limit height $e\in A\cap D$, all sufficiently late marks
$i$ have a limit ancestor in $A$ strictly between $i$ and the next
point of $D$.

In the [space of paths](../../../lean/TopologyByExample/OpenProblems/Resolved/MarkedTree/System.lean),
each ancestor gives a larger cone of paths. This lets the marked ladders
provide the covers needed for complete normality. The levels and tips
form the nonparacompact open subspace of the one-point compactification.
In the forcing construction the club stages handle arbitrary sets of
heights. Other stages supply pseudointersections of towers and thin
sets. The [paired master conditions](../../../lean/TopologyByExample/Forcing/MarkedTree/Master.lean)
retain the required cardinal bounds while preserving reflection at
the marked levels.

### B without J

[Labelled crossing](../../../lean/TopologyByExample/Theorems/SequentialB/LabelledCrossing.lean)
concerns pairs of disjoint sets of integers. If every family of at most
$\aleph_1$ separators misses pairs on uncountably many labels, there
is an uncountable family of pairwise crossing pairs with distinct labels.
Combined with Martin's axiom at $\aleph_1$, this gives B. In a completely
normal compactum a sequence without a convergent subsequence would give
such pairs by splitting sets of indices into two pieces with disjoint
cluster sets. Complete normality rules out the crossing family.

The [joint model](../../../lean/TopologyByExample/Forcing/LabelledPairs/Model.lean)
starts by intersecting a tower with a Cohen real. The iteration preserves
the chain condition of the product for this tower. Some stages treat the
listed partial orders and others use guesses to add cliques in the
crossing graph. The result satisfies Martin's axiom at $\aleph_1$ and
labelled crossing. The Martin NSV tower gives ¬J. In particular the
model gives B and ¬J with continuum $\aleph_2$.

### Tr without J

The same joint model refutes $Tr ⇒ J$. The
[lifting theorem](../../../lean/TopologyByExample/Theorems/LabelledAutomorphisms/Lift.lean)
gives $Tr$ from Martin's axiom at $\aleph_1$ and labelled crossing.

In a second countable Hausdorff space, write an open graph as a countable
union of basic open rectangles. The two sets of indices recording which left
and right sides contain a point form a disjoint pair. Label each pair by
the basic neighbourhoods of the point. Unless the graph contains an
uncountable clique, labelled crossing gives at most $\aleph_1$ separators
covering the points, adding one separator for each of the countably many
exceptions. Each separator covers an independent set.

In the sharp dichotomy this allows $\aleph_1$ independent pieces at each
level. Martin's axiom makes a union of $\aleph_1$ meagre sets meagre.
Consequently a closed cover of the auxiliary fibre still has a piece
with interior, and the final selector argument still has a nonmeagre
piece. For the tree argument, choose a branch missing the projections of
the countable dense sets of all the pieces. Since $\mathfrak b>\aleph_1$,
the bounds for the lengths of the approximations have a common eventual
bound. Split the branch into alternate intervals using this bound. For
each piece discard an even number of initial intervals, enough to make
the bound work, preserving the gaps. On the power set of either half
this gives at most $\aleph_1$ Baire measurable selectors.

Here is the [reduction to countably many selectors](../../../lean/TopologyByExample/Theorems/LabelledAutomorphisms/Selectors.lean).
Write $\Phi$ for a lift of an automorphism of $\mathcal P(\mathbb N)/\mathrm{fin}$
and $D$ for the half under consideration. All the selectors are continuous
on a common residual subset of $\mathcal P(D)$. Padding alternate blocks
to land in that subset gives continuous functions $F_i$ on the whole
Cantor space such that for each $x$ some $F_i(x)$ agrees with
$\Phi(x\cap D)$ modulo finite sets.

For each $i$, cylinder $s$ and bit $n$, choose a coordinate $d(i,s,n)$
whose toggle can change bit $n$ of $F_i$ inside $s$, using a default
coordinate for constant bits. Continuity gives such a toggle whenever the
bit varies. Consider the countably many candidates for fixed $i$,

$$
A \longmapsto \{n\in\Phi(D):d(i,s,n)\in A\}.
$$

Suppose for each $i$ all its candidates fail at some $A_i\subseteq D$.
Choose a generic $x$ and choose $i,j,k$ correct at $x$, $x\cap A_i$,
$x\setminus A_i$ respectively. Beyond some finite cutoff,

$$
F_i(x)=(F_j(x\cap A_i)\cap\Phi(A_i))\cup
        (F_k(x\setminus A_i)\setminus\Phi(A_i)).
$$

For each choice of indices and cutoff this is a closed condition.
Avoiding the boundaries of these sets ensures the equality holds on a
cylinder $s$ about $x$. We can also require $\Phi(x\cap D)$ to split
every infinite set of bits in $\Phi(D)$ on which some $F_i$ is constantly
one or constantly zero on a given cylinder, taking the full set of such
bits for each choice of $i$, cylinder and value. Indeed, by surjectivity
each such set is the image modulo finite of an infinite subset of $D$.
Splitting that preimage is a comeagre condition on $x$, and the
automorphism preserves infinite intersections and differences.
There are at most $\aleph_1$ requirements of both kinds together.

Thus only finitely many bits in $\Phi(D)$ are constant for this $i,s$.
For every remaining sufficiently large bit the equality on $s$ forces
$d(i,s,n)\in A_i$ exactly when $n\in\Phi(A_i)$. The candidate for $s$
therefore succeeds at $A_i$, a contradiction. Both halves of the
branch have countable covers by continuous selectors, as does the
branch. One such branch per perfect family suffices for the partition
argument giving a completely additive lifting.

### Tr without B

[Induced automorphisms in a random extension](../../../lean/TopologyByExample/Forcing/RandomAutomorphisms/Model.lean)
give a complete assignment in each of `realised_random_bounding` and
`realised_random_bounding_power`.
Start with the finite support iteration for independent splitting, using
empty bookkeeping. The intermediate Cohen stages and linked orders
supply the rigidity argument for the extension by $\aleph_3$ random
reals. The automorphisms are induced, giving Tr. In the same extension
supported splitting gives ¬B, and F holds as well. In particular this
one model refutes both $Tr ⇒ B$ and $F ⇒ ¬Tr$. In the power row, add
random reals at a strong limit cardinal above $\aleph_2$ of cofinality
$\omega_1$. The short union argument gives $2^{\aleph_1}>\mathfrak c$.
Rigidity and supported splitting hold together in this extension too.

### A without J

[The point construction with a uniformising tower](../../../lean/TopologyByExample/Forcing/CompactTowers/Result.lean)
gives A and N with ¬J in four profiles with a Q-set and no Souslin
trees. The two coordinates of the bookkeeping list handle the partition
of Cantor space and the line coding for the tower. Both coordinates
are empty at the reserved stages for the point construction. Thus the
same model satisfies FP and SQ, which give A, and PP, which gives N.
The uniformising tower gives ¬J. The two choices for the uniformity
of the meagre ideal are independent of the partition choice. All
four models have continuum $\aleph_2$.

### Simultaneous Cohen witnesses

[CohenRows](../../../lean/TopologyByExample/Forcing/FilteredReals/CohenRows.lean)
keeps the intermediate Cohen extension when a branch is added. Its traced
filtration and, in the case $2^{\aleph_1}=\mathfrak c$, its splitting columns
survive. Together with the support, separation and unpredictability facts this
determines all 27 signs in each of `realised_cohen` and `realised_cohen_power`.

### Two choices of automorphisms in 2BQ

[SlottedBorel](../../../lean/TopologyByExample/Forcing/AutomorphismModels/Silver/SlottedBorel.lean)
uses two kinds of free stage. Mathias forcing adds unsplit reals at the
tagged stages. Laver forcing occurs at arbitrarily late stages with empty
bookkeeping value. The [point tests](../../../lean/TopologyByExample/Forcing/MeasuredModel/Slots/PointSteps.lean)
are now preserved at every sequence of lengths, enough to give Borel's
conjecture. The fixed sequence used in 4Q still validates the splitting
tasks. This gives J and Tr for both `realised_qSet_borel` and
`realised_qSet_borel_noSouslin`. In the latter model A, B and K also hold.

In [2BQ](../../../lean/TopologyByExample/Forcing/UnseparatedSteps/TowerRow.lean)
Mathias forcing along a tower gives large splitting. The preservation of
escaping pairs uses [selectivity of the coideal](../../../lean/TopologyByExample/Forcing/Mathias/CoidealEscape.lean)
at the Mathias stages and [separation at selected levels](../../../lean/TopologyByExample/Forcing/CreatureTower/Escape.lean)
at the splitting stages. Both choices about Souslin trees give J together
with LB, hence ¬Tr. Without Souslin trees the same model gives A, B and K.

### Two complete CH witnesses

[Diamond for stationary systems](../../../lean/TopologyByExample/Forcing/Constructible/DiamondStat/Model.lean)
and [ordinary diamond with ladder uniformisation](../../../lean/TopologyByExample/Forcing/LadderRows/CH.lean)
give two complete assignments for `realised_continuumHypothesis_tree`.
The former gives Hp and F and the latter gives ¬Hp and ¬F. All the other
signs agree. In particular the latter gives J, ¬B and ¬F in one model,
ruling out [two proposed equations](../universe-functions.md#two-predictions-refuted-by-the-same-ch-model).

### CH without Souslin trees

[Adding $\aleph_1$ random reals](../../../lean/TopologyByExample/Forcing/IdealChains/Models.lean)
over a model of CH with the ideal principle gives a complete assignment
for `realised_continuumHypothesis_souslinHypothesis`.
The ideal principle rules out Souslin trees in the random extension.
The forcing has size $\aleph_1$ and preserves CH. Ranked splitting gives
$¬B$ and the splitting diamond gives $¬N$. The same extension satisfies
F and Hp. The assignment agrees with the stationary diamond example on
all the other properties besides the existence of a Souslin tree.

The [preparatory iteration](../../../lean/TopologyByExample/Forcing/IdealChains/Iteration.lean)
uses the ideal order alone for $\omega_2$ stages. To keep CH, construct
simultaneous [master conditions](../../../lean/TopologyByExample/Forcing/IdealChains/Chain.lean)
for countable chains and find [common names](../../../lean/TopologyByExample/Forcing/IdealChains/Common.lean)
over different realisations of an initial segment. To protect a promise
in a countable model, bound the countably many relevant projections
modulo finite sets. After a finite deletion the bound respects the
promise. Keep new points out of the prescribed part of the complement.

For common names, record for each condition in the small model a set of
points to avoid. Index the rows and entries by names in the ground
model. The initial segment adds no countable sequences, so this table is
old. Work in one realisation and test all candidate tables in the larger
countable model arbitrarily late. Respect each applicable row when its
set can be avoided. Every genuine promise from any realisation has such
a row, since membership and the conditions for avoidance transfer
between realisations. The names chosen in the resulting descending
sequence therefore work simultaneously.

### Point families under CH

Two more iterations have CH and no Souslin tree. In the
[point family model](../../../lean/TopologyByExample/Forcing/PointChains/Result.lean)
each relevant family has an uncountable free subfamily, giving $N$.
The [compact point model](../../../lean/TopologyByExample/Forcing/CompactChains/Result.lean)
has both free sequence principles FP and SQ, giving $A$. Because CH gives
$J$, this model also has $B$. Both have $I$. These arguments leave open
whether the witnesses for $N$ and $A$ under these hypotheses can coincide.

Both iterations interleave the requirements on points with steps to
kill Souslin trees. The master conditions for chains of countable models
and the simultaneous choices of names keep the reals unchanged. In the
compact point argument a splitting relation and a failure of fullness
are handled at paired stages. In the splitting case start a list with
the principal ultrafilters. For each sequence already listed, the sets
belonging to all sufficiently late terms form a proper filter. Extend
it to an ultrafilter. Each set in that ultrafilter belongs to arbitrarily
late terms, so the extension gives the required cluster point. CH allows
these requirements to be met in a list of length $\omega_1$.

### A without N

A [third model under CH](terminal-paths.md) gives $A,¬N$, hence also
$O,B,J$. Construct a perfectly normal countably compact space of terminal
paths in a model of diamond. The compactification has continuous copies
of ordinal intervals in its remainder. They allow us to require a joint
closure property in the choice of the point forcing at each pair of
stages. The iteration then preserves the space while giving both FP
and SQ. The [model theorem](../../../lean/TopologyByExample/Forcing/CompactChains/Result.lean)
uses the same existential witness for GCH, the two free sequence
principles and the noncompact space. Only the forward direction of the
[interpretation](../../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/TrackedRule.lean)
is needed.

### K without N

[Complete the terminal path space](higher-paths.md) after adding
dominating reals. The strengthened ground construction confines each
compact subset of the remainder to finitely many rows. A condition
on the old clopens lets us recover the necessary closure properties
of the completed space throughout the iteration. It gives $¬N$
alongside FP, SQ, TI and $\mathfrak b=\aleph_2$. Thus $K$ holds
in the same model. It also satisfies $A,B,J$.

For comparison, with $\mathfrak t=\mathfrak c$ each of $K,L,Tr$
implies $N$. The [conditional implications](conditional.md)
include a comparison under GCH, where a combined point and ladder
iteration gives a complete assignment with $N,A,B,¬Hp,¬F$.

### A Souslin tree after adding a branch

The [tree model](../../../lean/TopologyByExample/Forcing/SelfTree/Model.lean)
for `realised_all_large` has $B,¬N,¬A$. It also gives $B$ with a Souslin
tree without a large cardinal hypothesis. The iteration preserving $S$
makes FP hold after forcing with $S$. In the extension WB gives $E$,
hence $J$, so FP gives $SA$ and together they yield $B$. The same WB
with the surviving Souslin tree gives $¬N,¬A$.

Start with diamond and construct a binary Souslin tree $S$ closed under
replacing initial segments. At height $2·α$ let $π$ and $ρ$ read the odd
and even bits respectively, with $2·α$ an ordinal product. Arrange that
$π$ maps into $S$ and that every extension of $π y$ in $S$ lifts to an
extension of $y$. At limit levels close a countable family of branches
under these operations while meeting the guessed maximal antichain.

For a branch $b$ added by $S$, take the
[quotient](../../../lean/TopologyByExample/Forcing/SelfTree/Quotient.lean)
whose nodes at level $α$ are $ρ y$ with $π y=b↾α$. Lifting gives
extensions, and the free even bits give splitting. For an antichain name
below a condition $p$, consider ground model nodes $y$ with $π y$ below
$p$ forcing some initial segment of $ρ y$ to be in the antichain.
Comparable nodes witness the same initial segment. Choosing one node for
each different witness thus gives an antichain of $S$, which is countable.
Every actual member is witnessed, by lifting a stronger condition deciding
its membership. This proves the quotient is still Souslin.

### Five complete assignments without Souslin trees

The [ladder book](../../../lean/TopologyByExample/Forcing/LadderPoints/Interleave.lean)
reserves the first five stages after a limit for the compact point construction.
A [small copy](../../../lean/TopologyByExample/Forcing/LadderPoints/Copy.lean)
transfers the isomorphism condition at the stationary set of heights where
the ladder order satisfies it. This suffices for CH in each initial segment
and the $\aleph_2$ chain condition at the end. The remaining stages include
uniformisers for all colourings, destruction of Souslin trees and the chosen
real-adding forcing, each cofinally often.

* [Sacks forcing and forcing with promises](../../../lean/TopologyByExample/Forcing/LadderPoints/Rows.lean)
  give complete assignments differing only in Pa. Both orders have the
  slalom property. The first preserves the closed partition and the second
  destroys it.
* In the [Miller models](../../../lean/TopologyByExample/Forcing/LadderPoints/Miller.lean)
  both MG and MB hold. At a limit reflecting the relevant functions, five
  totally proper stages leave the reals and sequences of reals unchanged.
  A Miller stage can therefore use the reflected data. Miller forcing alone
  at the free stages preserves a small base for a P-point, giving MR.
  Interleaving Silver forcing adds splitting reals cofinally often and
  refutes MR. The two assignments differ only in Mp.
* In the [Cohen model](../../../lean/TopologyByExample/Forcing/LadderPoints/Cohen.lean)
  three disjoint sets of limit stages serve three purposes. Two provide
  Silver and Cohen forcing for the automorphism argument. The third
  retains the whole block of five stages needed for compact points.
  This gives Tr, A, B and ¬F together in `realised_noSouslin_cohen`.

### Countably compact dense systems in 2BQ and 6BQ

The [weighted proof](research.md#weighted-hits-in-2bq-and-6bq) keeps a countably
compact dense system through the splitting tasks, Laver forcing, Mathias forcing
and destruction of Souslin trees. The [four models](../../../lean/TopologyByExample/Forcing/HitSystems/Weighted/Rows.lean)
give CD, US and ¬HS in one extension for each choice of splitting number
and Souslin's hypothesis. Thus ¬N, ¬A and ¬K hold together with J.
The positive witnesses for N in all four profiles and for A and K in
the two profiles without Souslin trees give eight pairs of opposite signs.
In the other two profiles ¬A is the only known sign for A.

### Splitting with countably supported codes

The [ranked splitting system](../../../lean/TopologyByExample/Theorems/SplittingCompacta/Ranked.lean)
gives $¬B$ in 10S, 10pS, 12S, 12pS, 12PS and 12PpS.
All six extensions satisfy $¬A,¬B,¬K,¬N,F,Hp$ simultaneously.
The difficulty is that a single level can have more than $\aleph_1$ nodes.

For each node choose a random coordinate at least as large as its height
and outside the supports of two countable codes. They record the node
and the levels of its first differences. A coordinate can serve many
nodes. For a given countable test, only coordinates in its countable
support can cause trouble. Each is used at only countably many heights.
The key is to bound the number of exceptions at one height using a
single coordinate.

Induct on the height. The earlier bounds imply hereditary separability
of the space of prefixes. At a successor, take a countable dense set in
the preceding projection and include representatives of both possible
lifts of its points and of its exceptional prefixes. The splitting
condition gives density everywhere else. At a limit take the countable
union of the earlier dense sets.

Group exceptional nodes using a given coordinate by the eventual bit
and its threshold. Above that threshold every first difference between
two nodes of the group must have the prescribed bit. The
[random forcing argument](../../../lean/TopologyByExample/Forcing/RankedSplitting/Coloring.lean)
splits such a group into countably many classes with bounded levels of
first differences. Indeed fix the other coordinates and approximate
the positive sections of the membership conditions by clopen sets.
For two sufficiently good approximations by the same clopen set,
the intersection of the sections has positive measure on **both**
values of every sufficiently late bit. The two codes are unchanged
by varying this coordinate. A late first difference would therefore
contradict the prescribed bit. Hereditary separability now makes each
class countable. The [transfer to the last extension](../../../lean/TopologyByExample/Forcing/RankedSplitting/LastStep.lean)
uses only tests coded by sequences of length $\omega_1$.

### Free sets with a small bounding number

The [two random extensions](../../../lean/TopologyByExample/Forcing/RandomFree/Models.lean)
over a model with $\mathfrak b=\aleph_1<\operatorname{cov}(\mathcal M)$
give L for 9S and 9XS. In fact the same extension gives L and Hp.
The [compact L-space constructions](../../../lean/TopologyByExample/Forcing/GenericLSpace/RandomRows.lean)
give $¬L$ and Hp for the very same exact profiles. In 9S one can
also combine L and V by adding $\aleph_3$ random reals.

The point is to obtain the [free or bounded principle](../../../lean/TopologyByExample/Forcing/RandomFree/Free.lean)
without making $\mathfrak b$ large. Write $W=\omega_1$. For a name for
a relation and a condition $p$, forbid slot $n$ at $x$ in column $\beta$
if $x<\beta$ and some condition below $p$ forces $x$ related to $\beta$
with relative measure at least $1/(8\cdot 2^n)$. Call a subset of
$W\times\omega$ approximated if each finite part lies in a single
column. Unless there is a large set with bounds for its finite subsets,
each approximated relation is supported on countably many points.
Otherwise some slot occurs at unboundedly many points. The corresponding
sets of columns have unbounded finite intersections, by adding a further
point above any proposed bound. Extend them to a uniform ultrafilter and
apply [sampling](../../../lean/TopologyByExample/Forcing/HereditaryRandom/Bounded.lean)
with the two identity functions.

A finite set is good if for each of its columns one can assign its points
distinct slots avoiding the forbidden pairs. With these slots, the
[sum of the measures](../../../lean/TopologyByExample/Forcing/RandomFree/Avoid.lean)
of the related events below $p$ is less than half the measure of $p$.
Here the passage from an event to a condition costs a factor of two.
An unbounded set all of whose finite subsets are good now yields a
large free set in a generic extension containing $p$.

To [obtain good sets](../../../lean/TopologyByExample/Forcing/RandomFree/Selection.lean),
use finite conditions and promises. A promise records an approximated
relation, a finite set of exceptions and a lower bound for the slots.
It requires an injective assignment of slots above this bound avoiding
the relation, on all points of the condition outside the exceptions.
The columns of points already chosen are promises with no exceptions.
To add an arbitrarily high point, first pass above the supports of all
current promises. Choose the column of the new point using a fixed
uniform ultrafilter whose limiting relation misses every point in the
tail where the conditions live.

For the [preservation argument](../../../lean/TopologyByExample/Forcing/RandomFree/Limits.lean),
thin to a delta system with a fixed number of promises and a common
strict upper bound on the slots used. Take ultrafilter limits of the
promises, with the root as exceptions and that upper bound as the new
lower bound. The root with these promises has the property that every
extension is compatible with almost all the original conditions for
the ultrafilter. Indeed its new assignments work on almost all the
corresponding promises. Their slots are disjoint from the old ones.
The petals eventually miss the countable supports of the promises of
the extension. This proves the countable chain condition, and choosing
the ultrafilter to contain the high values at one coordinate of the
unbounded family proves preservation of that family.

The iteration handles both these orders and the ordinary requests for
Martin's axiom restricted to orders preserving the family. The latter
requests give the cardinal bounds and exclude Souslin trees after
random forcing. The former suffice because each array and its table of
good finite sets occur together at an earlier stage satisfying CH.

### An automorphism in 5Q

The [permutation tower](../../../lean/TopologyByExample/Forcing/FilledTowers/Orbit/Model.lean)
gives a nontrivial automorphism, hence $¬Tr$, in both Hechler profiles
with a Q-set. Both have continuum $\aleph_2$. The weak separation
witnesses below are different extensions.

Interleave Cohen bits with the tower. Each point of the Q-set encodes
its index and all blocks of bits up to that index. Allow finitely many
blocks to change by a finite or cofinite set of bits. For each name
marking the points, evaluate it on the translated generics. A block
is good if changing it preserves every earlier mark on every translate.
Group the translates into cosets modulo changes on good blocks. Within
each coset identical points have identical marks, so they can be
[separated](../../../lean/TopologyByExample/Forcing/FilledTowers/Orbit/Separation.lean)
by the same code. The resulting order is $\sigma$-centred.

To see that the blocks still split, take a countable elementary
submodel containing a name for an infinite set of integers. Changes
at its first omitted ordinal fix the name. Even given an arbitrary
condition one can complement cofinitely many bits in that block and
[keep the two conditions compatible](../../../lean/TopologyByExample/Forcing/FilledTowers/Orbit/Start.lean).
Leave the finitely many specified bits alone. One more exception can
be chosen fresh so that at any coding stage where the block is bad the
occupied cosets and their translates are disjoint. At a good block
translation preserves the cosets. The two generics now read the same
infinite set and almost complementary splitters.

To remove Souslin trees, evaluate each proposed tree name at all the
translated generics. Glue the trees into a forest. At height $i$ retain
only the flags at blocks up to $i$ and those whose change can affect the
relation up to $i$. These finite labels are nested along a chain, so
only countably many occur on the chain. The section at any one label
is countable by the corresponding tree property. A single finite
colouring order can therefore specialise the trees simultaneously.
Translation respects this order. If two translated prescriptions were
to conflict at comparable nodes, the fresh flag would have to be
discarded at the lower rank. The lower node then did not move, giving
a conflict in a single prescription.

### Permutation towers without Q-sets

In each of the following four models the continuum is $\aleph_2$, there
are no Souslin trees and the permutation tower gives $¬Tr$.

For [the Hechler model](../../../lean/TopologyByExample/Forcing/FilledTowers/Orbit/Model.lean)
with $2^{\aleph_1}=\mathfrak c$, retain the forest orders from the
preceding construction and omit the orders coding subsets of a $Q$-set.
This gives more freedom to change the coins. If $K$ is a countable
elementary submodel containing the parameters, a flip in **any** block
outside $K$ preserves the generic filter on $K$. Indeed, every forest
label used in a condition in $K$ has height below $K\cap\omega_1$.
By the ccc, the names in $K$ for the tree relations below this height
give the same answers after the change. Thus the translated labels
[agree at these heights](../../../lean/TopologyByExample/Forcing/FilledTowers/Orbit/Fixed.lean).

Suppose $(x_i)_{i<\omega_1}$ enumerates distinct points of a $Q$-set.
For each $i$ take a [countable hull](../../../lean/TopologyByExample/Forcing/FreeHechler/HullTests.lean)
$K_i$ containing $i$, the parameters and a name for the sequence of
sets of finite prefixes of the $x_i$. Put $\delta(i)=K_i\cap\omega_1$.
Mark $x_i$ according to the first coin in block $\delta(i)$. Some
condition forces a name for a countable family of closed sets to
recover exactly this marking by their union, relative to the sequence.
Take a second countable elementary submodel $K$ containing the condition,
the parameters and this last name. Set $i=K\cap\omega_1$.
Then $\delta(i)>i$, so $\delta(i)$ belongs to neither $K$ nor $K_i$.
Changing the chosen coin preserves the condition and the family of
closed sets by agreement on $K$, and preserves $x_i$ by agreement
on $K_i$. This [contradicts the marking](../../../lean/TopologyByExample/Forcing/FreeHechler/Outside.lean).

For $2^{\aleph_1}>\mathfrak c$, use the
[common relation](free-branches.md) at cofinally many stages of the
[permutation tower iteration](../../../lean/TopologyByExample/Forcing/FreeTower/Schedule.lean).
This gives the free or bounded principle and hence $L$. The strict
inequality already rules out uncountable $Q$-sets. The three choices
of additional orders below all have $\mathfrak t=\aleph_1$.

| Additional orders | $\mathfrak s$ | $\mathfrak b$ |
|---|---|---|
| [Hechler and full-section Laver–Prikry](../../../lean/TopologyByExample/Forcing/FreeTower/Large.lean) | $\aleph_2$ | $\aleph_2$ |
| [Canjar](../../../lean/TopologyByExample/Forcing/FreeTower/Canjar.lean) | $\aleph_2$ | $\aleph_1$ |
| [None required](../../../lean/TopologyByExample/Forcing/FreeTower/Small.lean) | $\aleph_1$ | $\aleph_1$ |

For the small values the [preservation argument](../../../lean/TopologyByExample/Forcing/FreeTower/Catching.lean)
uses the labelled catching condition with a single possible label.
A set of pairs with this label carries exactly the information of its
first projection, so the preservation theorems for the permutation tower
and the common relation apply to the original unlabelled tests.

### Small splitting and large bounding in the power gap

For the fourth choice of the splitting and bounding numbers,
$\mathfrak s=\aleph_1<\mathfrak b=\mathfrak c=\aleph_2<2^{\aleph_1}$,
use the [common relation](free-branches.md) to organise specialisation.
The [conclusion](../../../lean/TopologyByExample/Forcing/FreeTower/Orbit.lean)
is again $¬Tr$ with no Souslin trees. Here we need only the colouring
of the resulting forest.

The key is to turn the thin relation $U$ into a forest. Keep an edge
into $y$ only if, for every $z$ with $z\to y$, the predecessors of
$z$ are exactly the predecessors of $y$ below $z$. The same test then
holds at each such $z$, by applying the equality twice. The
[pruned relation](../../../lean/TopologyByExample/Forcing/FreeTower/Prune.lean)
is transitive and its predecessors are linearly ordered. An uncountable
chain would contradict thinness since every finite subset would have a
strict upper bound. Moreover the embeddings of thin forests survive
pruning. Every edge into a marked point comes from a corresponding
edge of the original forest. Pulling back these edges gives the
predecessor equality at that point.

Interleave Hechler forcing with the specialisation orders for
[translates of these forests](../../../lean/TopologyByExample/Forcing/FreeTower/Common.lean).
A Souslin tree in the final extension would yield a thin forest by
discarding the edges out of a countable set of vertices. At a sufficiently
late stage its code is among those embedded in the common relation.
Pulling the [countable colouring](../../../lean/TopologyByExample/Forcing/FreeTower/Colour.lean)
back to a cofinal set and deleting the countable exception would
give an uncountable antichain in the original order.

### Countable traces in the power gap

The [next model](../../../lean/TopologyByExample/Forcing/TraceForest/Model.lean)
has no Souslin trees and satisfies
$\operatorname{non}(\mathcal M)=\aleph_1<\operatorname{cov}(\mathcal M)=\mathfrak c=\aleph_2<2^{\aleph_1}$.
It gives $¬Tr$ in `realised_noSouslin_cohen_power`, where the
[induced automorphism model](../../../lean/TopologyByExample/Forcing/AutomorphismModels/Silver/PowerRows.lean)
gives $Tr$.

We need the orders of finite partial colourings to have only countably many compatibility
patterns on any countable set of conditions. For a function
$g:\omega_1\to\omega_1$, [restrict the forest](../../../lean/TopologyByExample/Forcing/TraceForest/Gaps.lean)
once more. Keep an edge from $x$ to $y$ if for every $x\leq\beta<y$
with $g(\beta)\leq y$ there is a predecessor of $y$ strictly between
$\beta$ and $g(\beta)$. Bound the vertices of the countable set by $\delta$.
A vertex above both $\delta$ and $g(\delta)$ with any predecessor in the
set now has a predecessor between $\delta$ and $g(\delta)$ with the same
predecessors in the set. Thus [countably many representatives](../../../lean/TopologyByExample/Forcing/TraceForest/Types.lean)
suffice, including one for the empty pattern if needed.

Why do the embeddings still suffice to eliminate Souslin trees?
In each image the [first vertices above a cut](../../../lean/TopologyByExample/Forcing/TraceForest/First.lean)
pull back to an antichain, so their ordinals have a countable bound.
The [preparation](../../../lean/TopologyByExample/Forcing/TraceForest/Ground.lean)
alternates the embedding orders with countably closed orders adding
eventual bounds on functions from $\omega_1$ to $\omega_1$. A ccc name for
such a function has only countably many possible values at each argument,
so a ground function bounds it pointwise. We can therefore take $g$ to
dominate the bounds on first vertices eventually. Every predecessor of
an image vertex is in the image. Following predecessors down to the first
one above each cut shows that the edges [survive on a cofinal part](../../../lean/TopologyByExample/Forcing/TraceForest/Lift.lean).
Interleaving these colouring orders with Cohen forcing gives the required
covering number and a traced filtration, hence a nontrivial automorphism.

### Weak separation in 5Q

A family of at most $\aleph_1$ subsets of $\omega$ has some of its members
marked. [Weak separation](../../../lean/TopologyByExample/Forcing/Orthogonal/Principle.lean)
asks for a set almost disjoint from all the marked members that meets
each infinite member almost disjoint from them in an infinite set.

In [the two Hechler models](../../../lean/TopologyByExample/Forcing/LongMixedTower/MixedRows.lean)
start with a $\sigma$-centred NSV tower. It survives the Cohen extension
and the subsequent ccc iteration. To handle a family in the final model
put its members on successor rows of a relation on $\omega_1$ and
record the marking on row zero. One extra column outside $\omega$ ensures
that the iteration reads those rows as the given family. At the
corresponding stage the generic range weakly separates it.

The Hechler stages give $\mathfrak b>\aleph_1$. This allows one function
to bound the cutoffs used in countably many weak separations. The resulting
[diagonal argument](../../../lean/TopologyByExample/Forcing/Orthogonal/Diagonal.lean)
gives [complete normality](../../../lean/TopologyByExample/Forcing/Orthogonal/Normal.lean)
for the tower compactification. Hence J fails both with a Souslin tree
and under Souslin's hypothesis. Each profile already has a witness to J.

For [refined splitting](../../../lean/TopologyByExample/Forcing/LongMixedTower/SortedSchedule.lean)
use the same iteration. Sort the accepted orders on $\omega_1$ and
project their padded versions back to those orders. For the remaining
steps use the column bounds for the avoiding orders. To capture the nodes
needed for splitting at an intermediate stage, choose names for them in
the final model. By the countable chain condition, a ground set of at most
$\aleph_1$ names covers them. Evaluate these names at the intermediate
stage. This gives a small set of possible nodes there even when CH fails.
The resulting witnesses to $¬B,¬J,¬F$ in a single model settle whether
$¬B$ implies $J$.

### Prediction in the absence of closed partitions

In the [iteration with promises](../../../lean/TopologyByExample/Forcing/FanGuides/Rows.lean)
one can predict finite readings of paths through the tree of finite words
on $\omega_1$. The path must meet countably many dense sets. From some
length on, each reading must lie in a prescribed finite list. Letters of
the path can delay the growth of the list sizes. The preservation proof
uses the perfect trees of the iteration, with successors indexed by
countable ordinals. The final choice of power set size preserves these
predictions since all the tests can be coded by sequences of length
$\omega_1$.

[Guided prediction](../../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/GuidedRules.lean)
gives a completely normal compact Hausdorff space that fails sequential
compactness. Both `realised_noPartition` and `realised_noPartition_power`
thus admit $¬B$ together with $¬A$ and $J$.

Guided prediction also gives [escaping guesses](../../../lean/TopologyByExample/Forcing/OstaszewskiModels/Guided.lean)
and hence $¬N$. Code a finite set by each even letter and form successive
unions. Choose the height $δ$ closed under decoding and taking codes of
singletons. The even letters enumerate $δ$, so the unions exhaust $δ$.
To guess a given function on finite sets, require the letter at $2n$
to code its value on the union so far. This is a dense test, even when
$n$ must have a specified colour and exceed a given bound.
Thus the witnesses to $¬B$ obtained this way cannot witness $N$.

There is no need to change the generic extension to get the
[separation and unpredictability principles](../../../lean/TopologyByExample/Forcing/PromiseSeparation/Rows.lean).
Changing a late promise coordinate by an automorphism produces the
unpredictability witness. For separation one needs a family of such
changes under which every condition in the generic filter remains in
all sufficiently late modified filters. Induct on the stages and use
the countable support of each condition to take one bound on the
exceptional indices. The two principles give F and Hp, completing
both assignments.

### Combining prediction with ladder uniformisation

[Alternating ladder stages](../../../lean/TopologyByExample/Forcing/FanGuides/LadderRows.lean)
with either Sacks forcing or the perfect tree order with promises gives four
more complete assignments. In the presence of a Souslin tree, for either
choice of power set size, these differ from the previous assignments
for the same profile in exactly Hp and F. Both now fail.

Use one diamond sequence. Index the ladder system by limit ordinals at
which the guess is the entire ordinal. A correct guess for a guide must
omit at least the bit representing a member of the empty table. Hence
the heights used for preserving guides are outside the ladder index set.
At these heights, descending sequences meeting the dense sets of the
countable model have lower bounds in the ladder order. Every active
ladder below the height has already been handled. This permits the finite
readings of a guide to be preserved through the ladder stages.

### Martin's axiom and compact points

The [iteration for Martin's axiom](../../../lean/TopologyByExample/Forcing/MartinPoints/Models.lean)
gives A with continuum $\aleph_2$ without a large cardinal. Keep the
reserved stages yielding TI, FP and SQ. On the free stages use the
[bookkeeping for all small ccc orders](../../../lean/TopologyByExample/Forcing/MartinPoints/Iterand.lean).
FP gives SA, so SQ gives A.

Write $W=\omega_1$. A surjection from $W$ sending zero to the greatest
element of the order gives a preorder $R$ on $W$. A second relation
$E$ on $W$ codes the dense sets by its sections. Both have small names
[read correctly at every sufficiently late stage](../../../lean/TopologyByExample/Forcing/MartinPoints/Read.lean).
Schedule just the name for $R$. Test whether the reading is a preorder
with bounded antichains and greatest element zero. Use the full relation
if the test fails. Both choices are ccc and meet the isomorphism
condition since the conditions are countable ordinals.

For a ccc order in the final model, every antichain in a stage reading
$R$ correctly is already bounded there. Indeed it remains an antichain
in the final model and the bound there is a ground ordinal. Thus the
test succeeds at a stage where $E$ is also available. The step generic
meets all the sections, and its image generates the required filter.

### A nonsequential compactum with Martin's axiom

The [Dow compactum model](../../../lean/TopologyByExample/Forcing/DowCompacta/Models.lean)
has $Co,C,K,N,¬A$ and $\mathfrak c=\aleph_2$. It supplies the opposite sign of A
from the compact point model. The two constructions use different iterations.

In the [space](../../../lean/TopologyByExample/Theorems/DowCompacta/Space.lean)
there is a countable clopen neighbourhood $U_x$ for each $x<\omega_2$,
containing only $x$ and earlier points. Removing a finite union of earlier
neighbourhoods gives a local base. For each $y$, one can make such a removal
so that every remaining point agrees with $x$ about membership in $U_y$.
Induction gives compactness of each $U_x$. At the additional point $\infty$
take complements of finite unions of these compact neighbourhoods.
The original space is dense. No sequence of its points converges to
$\infty$, since some $U_x$ meets every given countably infinite set in
infinitely many points.

To see [countable tightness](../../../lean/TopologyByExample/Theorems/DowCompacta/Pattern.lean)
at $\infty$, suppose a set escapes every finite union but each countable
subset is covered by one. Recursively take $x_i$ outside a finite union
indexed by $F_i$ covering all the earlier $x_j$, for $i<\omega_1$. Choose
a bounded initial segment containing the points and the indices. There
is a countable colouring of the pairs $(x,y)$ with $x\notin U_y$ there.
Two pairs $(x,y),(a,b)$ of the same colour satisfy $x\notin U_b$.
At two different indices the same finite set of colours occurs on
$\{(x_i,y):y\in F_i\}$. The later finite union then misses the earlier
point, a contradiction.

The [iteration](../../../lean/TopologyByExample/Forcing/DowCompacta/Acceptance.lean)
interleaves three kinds of stages. Colouring stages specialise the earlier
square at limits. Block stages give the next row from finite approximations
with promises to avoid points or entire rows. The third kind handles all
names needed for Martin's axiom. The last two kinds occur only at successors.
The [limit argument](../../../lean/TopologyByExample/Forcing/DowCompacta/Limits.lean)
uses a countable elementary submodel to reduce an escaping family of
finite sets to a countable one. This is the hypothesis needed for the
countable chain condition at the next colouring stage.

To [capture a set](../../../lean/TopologyByExample/Forcing/DowCompacta/Requests.lean),
bound it by a nonzero ordinal and encode it by a sequence of labels for
test conditions at that ordinal. A nice name for this sequence has bounded
support. A later block stage reads it with the same enumeration of labels.
If no earlier row has infinite intersection with the set, every finite
union misses a point. Dense requirements then give infinitely many
points of the set in the new row.

### Keeping a tower and changing the tree

One can arrange $¬A,¬J$ together in each of three extensions with
$\mathfrak t=\mathfrak c=\aleph_2$. Start with a
[$\sigma$-centred NSV tower](../../../lean/TopologyByExample/Forcing/NSVTower/CentredModel.lean)
and a Souslin tree. Here the tower is a strictly increasing chain modulo
finite sets of length $\omega_1$ whose separation orders for clubs are
$\sigma$-centred. It survives ccc forcing and gives $¬J$ once
$\mathfrak t>\aleph_1$. Keep the block and colouring stages of the preceding
construction. These give $¬A$ in each case. The choice of orders on the
reserved stages gives the three alternatives.

* All ccc orders give [Martin's axiom](../../../lean/TopologyByExample/Forcing/DowCompacta/Models.lean).
* The [$\sigma$-centred orders](../../../lean/TopologyByExample/Forcing/DowCompacta/TreeModel.lean)
  suffice for the large tower number and allow us to keep the Souslin tree.
* After adding one Cohen real, use the [filling axiom](../../../lean/TopologyByExample/Forcing/DowCompacta/FillingModel.lean).
  The result satisfies Souslin's hypothesis and fails Martin's axiom.
  It also gives $K,L,Hp$.

**Keeping the tree.** In the second case, the whole iteration has ccc
product with every ccc order. To see this,
[run the same list of names](../../../lean/TopologyByExample/Forcing/DowCompacta/CentredRun.lean)
over a ccc extension. Induct on stages. Agreement on the earlier orders
gives the same forcing up to the current stage. Commuting the two generic
filters now gives the same interpretation of the current name. A countable
cover by centred sets persists. The finite conditions for the blocks and
colourings also stay the same. For the colouring order, apply the earlier
countable reduction argument *in the extension*. It applies to new families
there because it only needs the preceding construction, even if the list
of names misses new requests. Thus the lifted iteration is ccc and agrees
with the old one. Taking the other order to be the Souslin tree proves
the required preservation.

**Keeping the filling family.** The Cohen real gives a family of partial
functions indexed by $\omega_1$. On every unbounded set of indices and
for arbitrarily large $n$, all values $v<n$ occur at coordinate $n$.
[Complete the functions](../../../lean/TopologyByExample/Forcing/MixedIteration/Recurring.lean)
and arrange that every initial pattern recurs cofinally. There are only
countably many finite patterns, so one can discard a bounded initial
segment to remove all patterns with bounded occurrence, then copy a
remaining function into each vacated place. At reserved stages accept
names preserving filling. The block orders are $\sigma$-centred.

For the [colouring order](../../../lean/TopologyByExample/Forcing/DowCompacta/FillingColours.lean),
take conditions indexed by an unbounded subset of $\omega_1$. A triple
$(x,y,k)$ gives the pair $(x,y)$ one of its colours $k$. Call $(x,k)$ its tag.
Thin to a common finite size bound, then maximise the finite set of tags
common to an unbounded subfamily. Call the first coordinates of the
remaining tags of each condition its petal. Any countable set meets the
petals at only boundedly many indices. For arbitrarily large $n$ each
$v<n$ occurs at unboundedly many remaining indices, since otherwise
taking one bound for each sufficiently large $n$ would contradict filling
on a tail.

Choose a condition for each of these $n$ requests so that their union
is a condition. Allow an extra countable set that all petals must miss.
For one request, the available petals escape every finite union of rows,
since each row is countable. The countable reduction gives a countable
sample with the same property. Recursively solve the other requests
with all the rows indexed by second coordinates in the sample added to
the forbidden set. Now choose a member of the sample whose petal misses
all rows indexed by the recursive solution. The two avoidances prevent
conflicts between tags outside the root and the other side's rows.
The common tags already satisfy every restriction on both sides.
The union therefore works, as required for filling.

### Large tower number without Martin's axiom

In [the model with large tower number](../../../lean/TopologyByExample/Forcing/TowerPoints/Result.lean)
combine the compact point and thin set stages with $\sigma$-centred
orders adding pseudointersections. The latter tasks suffice to make
$\mathfrak t>\aleph_1$. The iteration also adds Cohen reals and deals
with Souslin trees. For the [failure of Martin's axiom](../../../lean/TopologyByExample/Forcing/TowerPoints/NoMartin.lean),
take disjoint finite rows of size $n+2$ and the ground family of partial
selectors. The iteration preserves the fact that any countable collection
of selectors can be met by a single ground partial selector. Martin's
axiom would give a selector eventually avoiding each member of the
ground family. Apply the preserved property to its countably many finite
modifications. For the partial selector meeting them all, change the finitely
many agreements to obtain a disjoint modification, a contradiction.

Reserve two disjoint reaching sets for Silver and Cohen forcing and
a third for the construction of compact points. Both Silver and Cohen
preserve the finite rows. The promise orders are $\sigma$-centred and
hence preserve escaping pairs, as do the other iterands. The same
extension now contains the unseparated steps giving J and satisfies
the automorphism principle giving Tr. There is also a version with
a Souslin tree. Omit the compact point and specialisation stages,
using just Silver and Cohen forcing between tasks. All the orders
then preserve a ground Souslin tree. This proves J and Tr in the
tree case without the supercompact cardinal used for the simultaneous
witness with A and B.

### Chains and colourings

In both all-large models, [DC](../../../lean/TopologyByExample/Theorems/UniverseProperties/DenseChains.lean)
says that one chain of infinite subsets of $\omega$, ordered by almost
inclusion, meets any given continuum many dense families for inclusion.
This gives T. For a sequence without a convergent subsequence and a
point $x$, the sets of indices whose images miss a neighbourhood of $x$
are dense. Otherwise the sequence restricted to some infinite set converges
to $x$. If there are at most continuum many points, take a chain meeting
all these families. The tail cluster sets along the members of the chain
are nonempty, closed and nested. A point in their intersection contradicts
the choice of the chain.

For the [preservation argument](../../../lean/TopologyByExample/Forcing/DenseChains/Extension.lean)
start with $\mathfrak t=\mathfrak c=\aleph_2$. The final tree forcing
has size at most $\mathfrak c$ and adds no reals. In the ground model,
enumerate pairs of conditions and real indices. At each stage take a
pseudointersection of the earlier sets. Refine it to a member of the
indexed family forced by some stronger condition if possible. Otherwise
keep the pseudointersection. In the latter case no stronger condition
can give a hit below it. Since every infinite subset in the extension
is a ground real, density rules out this alternative in the generic
filter.

In the two models of the filling axiom, [FM gives GK](../../../lean/TopologyByExample/Forcing/FillingAxiom/Colouring.lean)
and hence Hp. Conditions are finite sets of triples $(\alpha,n,m)$
with compatible choices at each colour $n$. Each ordinal occurs at some
colour. The dense requirements for that colour give arbitrarily large
$m$, since a blocker would conflict with the original choice.

Finally [TF and HS imply X](../../../lean/TopologyByExample/Theorems/UniverseProperties/HittingChains.lean).
In the two refined Hechler models with a Q-set, TF and the failure of X
therefore give the failure of HS. Together with $\mathfrak c=\aleph_2$
this gives $¬Al$ in the very extension witnessing $¬B,¬J,¬F$.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
The new forest results were integrated by Codex (OpenAI's AI model) under the direction of
Vinicius de Oliveira Rodrigues.
