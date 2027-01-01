# Implications between the fourteen topological properties

**Two implications hold, $F ⇒ J$ and $F ⇒ Hp$.** Assume every normal
first-countable $T_1$ space is $\aleph_1$-collectionwise Hausdorff. Then

* every separable completely normal compact Hausdorff space has countable tightness, and
* every completely normal Corson compactum is hereditarily paracompact.

The [fourteen statements](../universe-properties.md#fourteen-properties-without-a-known-translation)
give $14·13=182$ questions $P ⇒ Q$ with $P$ and $Q$ distinct. Here both letters occur
positively. For conclusions such as $Al ⇒ ¬Mp$ see the
[signed implications](../universe-implications.md). For implications
under GCH and other additional hypotheses see the
[conditional tables](conditional.md).

## Why F implies J

The intermediate property $E$ says there is no uncountable $Q$-set of reals.
In a $Q$-set every subset is relatively $F_σ$.

* [F implies E](../../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/TranslatedPropertyRules.lean).
  Given an uncountable $Q$-set, take a subset of size $\aleph_1$ and use it
  as the axis of a Niemytzki plane. The resulting space is normal, first
  countable and Hausdorff. The axis is closed and discrete. Pairwise disjoint
  open neighbourhoods of its points would contradict separability.
* [E implies J](../../../lean/TopologyByExample/Theorems/CompletelyNormalTightness.lean).
  A separable completely normal compactum of uncountable tightness yields
  an increasing $\omega_1$-tower with completely normal tower space.
  In the open subspace consisting of the natural numbers and the points of
  successor index, the latter form an uncountable closed discrete set.
  Coding these points by sequences from the dense countable set gives
  an uncountable $Q$-set.

## Why F implies Hp

The [proof for Corson compacta](first-countable.md) splits at the
bounding number. For $\mathfrak b>\aleph_1$ a counterexample would
predict every subset of a stationary set from finite words. Attaching
the corresponding sequences of words to their limits gives a normal
first-countable space contradicting $F$.

For $\mathfrak b=\aleph_1$ the proof works directly with neighbourhoods
of a closed discrete set. Each punctured compact neighbourhood splits
into a relatively closed part and its complement, each partitioned into
clopen pieces lying inside $\sigma$-compact sets missing the centre.
Labelling these pieces by an unbounded scale lets us use $F$ to
separate the points.

## The implication table

The rules imply 2 of the 182 implications. Countermodels refute 175, leaving 5 undecided.

Read from row to column. Y means implied, a number identifies a countermodel and ? means undecided. The diagonal is omitted.

| ⇒ | L | N | K | T | A | B | J | V | I | Hp | F | Mp | Al | Tr |
|---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
| L | — | 5 | 5 | 5 | 5 | 5 | 7 | 7 | 5 | 17 | 7 | 5 | 5 | 13 |
| N | 1 | — | 1 | 1 | 10 | 10 | 7 | 7 | 1 | 1 | 1 | 1 | 1 | 2 |
| K | 19 | 14 | — | 14 | 11 | ? | 7 | 7 | 12 | 17 | 7 | 7 | 7 | 12 |
| T | 3 | 3 | 3 | — | 3 | 3 | 7 | 3 | 3 | 8 | 7 | 6 | 3 | 3 |
| A | 1 | 14 | 1 | 1 | — | ? | 15 | 12 | 1 | 1 | 1 | 1 | 1 | 2 |
| B | 1 | 9 | 1 | 1 | 9 | — | 7 | 7 | 1 | 1 | 1 | 1 | 1 | 2 |
| J | 1 | 3 | 1 | 1 | 3 | 3 | — | 3 | 1 | 1 | 1 | 1 | 1 | 2 |
| V | 1 | 4 | 1 | 1 | 4 | 4 | 16 | — | 1 | 1 | 1 | 1 | 1 | 2 |
| I | 8 | 8 | 8 | ? | 8 | 8 | ? | 8 | — | 8 | 8 | 8 | 8 | 8 |
| Hp | 3 | 3 | 3 | 4 | 3 | 3 | 7 | 3 | 3 | — | 7 | 4 | 3 | 3 |
| F | 3 | 3 | 3 | 4 | 3 | 3 | Y | 3 | 3 | Y | — | 4 | 3 | 3 |
| Mp | 2 | 3 | 2 | 2 | 3 | 3 | ? | 3 | 2 | 2 | 2 | — | 2 | 2 |
| Al | 6 | 6 | 6 | 14 | 6 | 6 | 18 | 6 | 6 | 18 | 18 | 6 | — | 12 |
| Tr | 1 | 4 | 1 | 1 | 4 | 4 | 7 | 7 | 1 | 1 | 1 | 1 | 1 | — |

Each string uses the column order above. A question mark leaves that property unspecified.

| No. | Signs | Countermodel |
|---:|---|---|
| 1 | `-+--++++-----+` | `TopologyByExample.Forcing.CompactPoints.exists_cohen_ladder_points (realised_noSouslin_cohen)` |
| 2 | `-+--++++---+--` | `TopologyByExample.Forcing.CompactPoints.exists_miller_ladder_points (realised_miller_noTree)` |
| 3 | `---+--+--+++--` | `TopologyByExample.Forcing.Capturing.exists_miller_tree_fanGuessing (realised_miller_power)` |
| 4 | `------++-++--+` | `TopologyByExample.RandomAutomorphisms.exists_random_bounding_induced (realised_random_bounding)` |
| 5 | `+-----++-++--?` | `TopologyByExample.Forcing.RandomFree.exists_keeping_readings_free (realised_random_keeping)` |
| 6 | `---+--+--++-+?` | `TopologyByExample.Forcing.UniverseProfile.realised_hechler_splitting_hitting (realised_hechler_power)` |
| 7 | `++++?+--?+---+` | `TopologyByExample.Forcing.UniverseProfile.realised_martinAxiom_labelledCrossing_tower (realised_martinAxiom)` |
| 8 | `---+--+-+-----` | `TopologyByExample.Forcing.exists_gch_tree_ladder_diamond (realised_continuumHypothesis_tree)` |
| 9 | `---+-++-+??---` | `TopologyByExample.Forcing.UniverseProfile.exists_gch_normal_dense` |
| 10 | `-+-+--+-+??---` | `TopologyByExample.Forcing.UniverseProfile.exists_gch_pointFamiliesFreeIn_capturingIn` |
| 11 | `++++-?--?+---?` | `TopologyByExample.Forcing.DowCompacta.exists_filling (realised_largeTowerNumber_noTree)` |
| 12 | `?++++++--??-+-` | `TopologyByExample.Forcing.FarRelationRows.exists_laver_joint_hitting (realised_laver_noTree_power)` |
| 13 | `++++???-?+----` | `TopologyByExample.Forcing.UniverseProfile.exists_largeTowerNumber_noTree_filling (realised_largeTowerNumber_noTree)` |
| 14 | `?-+-+++?-??-+?` | `TopologyByExample.Forcing.Tracked.exists_higher_noncompact` |
| 15 | `-+--+?-?------` | `TopologyByExample.Forcing.UniverseProfile.exists_qSet_uniformisingTower_points (realised_qSet_noPartition_noSouslin)` |
| 16 | `-+--??-+-----?` | `TopologyByExample.Forcing.Tall.exists_sigma_columns_nsv (realised_largeTowerNumber_tree)` |
| 17 | `+++??????--?-?` | `TopologyByExample.Forcing.MarkedTree.exists_model` |
| 18 | `-?--??-?----+?` | `TopologyByExample.LongHitting.exists_hitting_tower (realised_hechler_qset_tree)` |
| 19 | `-?+???????????` | `TopologyByExample.Forcing.LabelCovers.exists_freeBlocksIn_labelsIn` |

The nineteen records suffice for every refutation in the table, without
large cardinal assumptions. To check an entry, look up its number. The
string has a plus at the premise and a minus at the conclusion. For
example, $L ⇒ N$ fails in a model with $L$ and $¬N$. That same model
also refutes $L ⇒ K$. The [self-projecting tree](../../../lean/TopologyByExample/Forcing/SelfTree/Model.lean)
provides a single model with $B$, $¬N$ and $¬A$. The
[thinning construction](conditional.md#b-without-a-under-gch) gives
the same three signs with GCH.
The [Dow compactum model](handoff.md#a-nonsequential-compactum-with-martins-axiom)
refutes both $N ⇒ A$ and $K ⇒ A$. Martin's axiom at $\aleph_1$ gives $K$
and $N$ there. The compactum is countably tight and fails to be sequential.
In [four models with a uniformising tower](handoff.md#a-without-j), $A$
and $N$ hold but $J$ fails.
The [terminal path model](terminal-paths.md) gives $A$ with $¬N$ under GCH.
It preserves a perfectly normal countably compact noncompact space
while forcing both free sequence principles that suffice for $A$.
The [random extension](handoff.md#tr-without-b) gives $Tr$ with $¬B$.
[Labelled crossing and a tower](handoff.md#b-without-j) give $B$ and
[$Tr$](handoff.md#tr-without-j) together with $¬J$.

The [Hechler iteration](handoff.md#small-hitting-and-supported-splitting)
gives $Al$ with $¬B$ for each of the two choices of cardinal arithmetic.
The [longer iteration](handoff.md#al-without-j) gives $Al$ with $¬J$.
In the [marked tree model](handoff.md#k-and-l-without-hp), $K$ and $L$
both hold while $Hp$ fails.

The [covering algebra](label-covers.md) gives $K$ and $¬L$ together.
Every compact hereditarily separable Hausdorff space is perfectly
normal, but some perfectly normal compact Hausdorff space is
nonseparable. The [capturing construction](conditional.md#n-without-a-or-b-under-gch)
gives $N,¬A,¬B$ together under GCH.

## Compact neighbourhoods when K holds and N fails

The [higher continuum model](higher-paths.md) gives $K,A,B,J$ and
$¬N$. This time add dominating reals cofinally often. The live paths
of the compactification stay fixed while new terminal paths appear.
In each extension one can reconstruct their topology from the
original clopens. The thin set principle, the large bounding number
and $A$ give $K$.

Under $K$, [a counterexample to $N$](../../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/Neighbourhoods.lean)
can be taken Hausdorff with no compact hereditarily separable neighbourhood
at any point. With $L$ as well, it has no compact neighbourhood at all.
Indeed, a compact subspace is first countable by perfect normality, and
each of its closed subsets is separable by $L$. Given any subset, take a
countable dense set in its closure. Approximate each point of that dense
set by a sequence from the subset to obtain a countable dense set in the
subset itself.

To [obtain the first reduction](../../../lean/TopologyByExample/Theorems/UniverseProperties/CompactNeighbourhoods.lean),
pass to the separation quotient. Each discrete subspace is locally closed,
hence a countable union of closed discrete sets, which are finite by
countable compactness. Let $U$ consist of points with compact hereditarily
separable neighbourhoods. Every subspace of $U$ is locally separable and
has the countable chain condition, hence is separable. Apply $K$ to the
one-point compactification of $U$. The added point is a $G_δ$, so $U$
is Lindelöf. Its closed complement is still noncompact, since otherwise
the entire space would be Lindelöf and countably compact.

A compact hereditarily separable neighbourhood in this complement, together
with $U$, would contain a closed neighbourhood of the same point in the
whole space. This closed neighbourhood would be hereditarily separable,
Lindelöf and countably compact, hence compact. That would put the point in $U$.

## Where evidence is missing

For the remaining five questions even the informal arguments recorded here
give no answer. Each entry on the right is a separate proposed conclusion.

| Premise | Conclusions |
|---|---|
| K | B |
| A | B |
| I | T, J |
| Mp | J |

### A selection test for failure of B

Let $X$ be a completely normal compact Hausdorff space. Suppose $s_n$
are infinite subsets of $X$, none containing a convergent sequence
of distinct points. For example, take any infinite subsets of the
range of a sequence witnessing the failure of $B$. There is a
[selection](../../../lean/TopologyByExample/Theorems/ClusterSelection.lean)
$t\subseteq\bigcup_n s_n$ meeting infinitely many $s_n$ in infinite
sets, with the following property. Whenever $F$ is closed, $U$ is open
and $F\subseteq U$, if $s_n\setminus F$ is finite for every $n$ then
$t\setminus U$ is finite. In particular, every clopen set meeting each
$s_n$ in a finite set meets $t$ in a finite set.

Each $s_n$ has infinitely many accumulation points. Otherwise we could
isolate one of them from the rest by a closed neighbourhood. Any
sequence of distinct points of $s_n$ in that neighbourhood would
converge to this point by compactness. Choose distinct accumulation
points, one from each row, then pass to infinitely many rows so the
chosen points have pairwise disjoint open neighbourhoods $V_i$.
Write $P$ for these points and $Z$ for the complement of $\bigcup_i V_i$.
The sets $P$ and $Z\setminus\overline P$ are separated. By complete
normality there is an open set $O$ containing $P$ with
$\overline O\cap Z\subseteq\overline P$. Select from each retained row
all its points in $O\cap V_i$. The closed set $F$ contains
$\overline P$, so the compact set $\overline O\setminus U$ is covered
by finitely many $V_i$. Only the corresponding rows can contribute
errors, finitely many each.

If $X$ has no nontrivial convergent sequences anywhere, every Hausdorff
continuous image has [the $\alpha_3$ property](../../../lean/TopologyByExample/Theorems/AlphaImages.lean).
Indeed, given countably many countably infinite sets converging to one
point in the image, lift them by a section. For each open neighbourhood
of the point take a smaller closed neighbourhood and apply the test to
their inverse images. The selected set maps injectively to a set
converging to the same point and meeting infinitely many of the
original sets in infinite sets.

### Restrictions on a counterexample to K ⇒ B

If $K$ holds but $B$ fails then either $2^{\aleph_1}=\mathfrak c$
or some perfectly normal compact Hausdorff space is nonseparable.
With $2^{\aleph_1}>\mathfrak c$, the closure of any sequence
witnessing failure of $B$ has countable spread and cannot be
hereditarily separable. A [compact image of a closed subspace](conditional.md#separability-and-countable-spread)
of this closure then refutes $L$.

### Restrictions on a counterexample to A ⇒ B

Assume $A$ and suppose a sequence in a completely normal compact
Hausdorff space has no convergent subsequence. Then its closure
$K$ is a separable completely normal compactum. It cannot be countably
tight, since $A$ would make it sequential and hence sequentially compact.
Consequently $\mathfrak t=\aleph_1$ by the
[subsequence argument](conditional.md#large-tower-number). Also $J$
fails, so there is an uncountable $Q$-set and $2^{\aleph_1}=\mathfrak c$.

In fact $K$ [cannot be Moscow](../../../lean/TopologyByExample/Theorems/CountableSpread/Moscow.lean).
This means some point in the closure of an open set belongs to no
$G_\delta$ contained in that closure. To see this, first note that
no closed subspace maps continuously onto $2^{\omega_1}$. Such a
surjection would be closed and preserve complete normality, which
the cube lacks. The [convergent free sequence theorem](../../../lean/TopologyByExample/Theorems/ConvergentFreeSequence.lean)
therefore gives a free sequence of length $\omega_1$ with limit $p$.
Split the sequence into two cofinal parts. Freeness separates them,
so they have disjoint open neighbourhoods $U$ and $V$. Then
$p\in\overline U$, but each $G_\delta$ containing $p$ contains a
tail of the sequence and thus meets $V$.

This rules out a [proposed construction by projections](../universe-principles/open-implications.md#83-an-obstruction-to-preserving-countable-closures).
If a projection captures the closure of a countable dense subset of $U$
in the sense described there, its fibre over the image of $p$ would
be precisely such a $G_\delta$ contained in $\overline U$.

### Restrictions on a counterexample to Mp ⇒ J

At continuum $\aleph_2$ the [Miller approximation principle](../../../lean/TopologyByExample/Theorems/MillerProductPrinciples.lean)
alone [implies $J$](../../../lean/TopologyByExample/Theorems/UniverseProperties/TowerApproximation.lean).
In particular the proof of $Mp$ from all three Miller principles cannot
supply a counterexample at that continuum.

To see this, suppose that $J$ fails and take an increasing tower with
completely normal tower space. Given proposed approximations $a_n⊆\mathbb N$
and a starting index $s$, choose $t>s$ so that for each $n$ the set $a_n$
makes a mistake at or beyond $n$ in colouring the interval $(s,t]$ zero
and $(t,t+1]$ one. Here an interval stands for the difference of the tower
members at its endpoints. Each $n$ rules out at most one $t$, since the
second interval for an earlier choice lies almost entirely in the first
interval for a later choice.

Use the first mistake plus one as the required length for each $s,n$.
[Small predictors](../../../lean/TopologyByExample/Theorems/UniverseProperties/SmallPredictors.lean)
give at most $\aleph_1$ sequences of approximations. Every set of integers
agrees with one sequence up to the required lengths arbitrarily late for
each $s$. Assign each sequence its own pair of intervals, above all the
previous pairs. Complete normality gives a single set realising their
colours up to finitely many errors on each interval. It defeats every
approximating sequence at its assigned start.

There is also a [restriction from $Mp$ itself](../../../lean/TopologyByExample/Theorems/UniverseProperties/UnboundedTower.lean)
at continuum $\aleph_2$. For *every* such tower $(A_\alpha)$ and every
$S⊆\mathbb N$ with all the differences $S\setminus A_\alpha$ infinite,
the functions
$$
  n \longmapsto \min\{k≥n:k∈S\setminus A_\alpha\}
$$
must have a common eventual bound.

Indeed, $Mp$ gives $\mathfrak d>\aleph_1$, hence $\mathfrak d=\mathfrak c$
here. In Cantor space, take the sequences eventually zero on some
$S\setminus A_\alpha$ and those eventually one on some $S\setminus A_\alpha$.
These two disjoint sets are each unions of $\aleph_1$ compact sets.
By [compact separation](../../../lean/TopologyByExample/Theorems/UniverseProperties/CompactSeparation.lean),
$\aleph_1$ compact sets cover Cantor space with each missing at least one
of the two sets.

Assign disjoint ordinal intervals to the members of this cover. For a
compact set missing the zero side, start at any unused level $s$ above
the earlier intervals. For each $n$, compactness gives $f(n)≥n$ such
that every sequence in the compact set has a one in
$[n,f(n)]∩(S\setminus A_s)$. Without a common eventual bound, some
$t>s$ has $S\setminus A_t$ missing infinitely many of these intervals.
Prescribing zero on $A_t\setminus A_s$ therefore excludes the whole
compact set even allowing finitely many errors. Interchange zero and one
for a compact set missing the other side. Complete normality realises
all the prescriptions, contradicting the cover.

### Compact separation and Menger products

In fact at $\mathfrak d=\mathfrak c$ we have an
[equivalence](../../../lean/TopologyByExample/Theorems/UniverseProperties/MengerRectangles.lean).
We use the [form of $Mp$ for separable metrizable factors](../../../lean/TopologyByExample/Theorems/MengerProductReal.lean).
It holds precisely when, for every two disjoint Menger subsets $A,B$
of a compact metrizable space $X$, the space $X$ can be covered by fewer
than $\mathfrak d$ compact sets each missing $A$ or $B$.

Suppose first that such a cover fails. Let $E$ be the set of binary
matrices with an all-zero row. The sets $A×E$ and $B×E$ are Menger,
since $E$ is a countable union of compact sets. List the compact sets in
$X×2^{\mathbb N×\mathbb N}$ missing at least one of these products, and
list the functions $\mathbb N→\mathbb N$, both in $\mathfrak c$ steps.
At each step choose a point outside the compact sets listed so far,
with second coordinate the graph of a function above the function at
this step.

Indeed, for each listed compact set and each row, project the part with
that row empty onto $X$. These are fewer than $\mathfrak d$ compact sets
each missing $A$ or $B$, so some $x$ lies outside them all. Over $x$ the
matrices of each listed compact set have a one in every row. By compactness
one function per set bounds the first ones. Choose a function exceeding
each bound somewhere and above the prescribed function.

Adjoin all the chosen points to each product. Each enlarged space is
[Menger](../../../lean/TopologyByExample/Theorems/UniverseProperties/CompactConcentration.lean).
Every open set containing the original product misses fewer than
$\mathfrak d$ chosen points, so one can use even covers on the product
and odd covers on the remaining points. But the diagonal in the product
of the enlarged spaces is closed and maps continuously onto a dominating
family by reading the graphs. This contradicts $Mp$.

The converse needs no cardinal hypothesis. Given separable metrizable
Menger factors, refine each cover of their product to a countable cover by open rectangles
$U_{jk}×V_{jk}$, where $j$ indexes the covers and $k$ the rectangles.
Take $A$ to be the binary matrices $z$ for which there is an $x$ in the
first factor such that, for all sufficiently large $j$ and every $k$,

$$x∈U_{jk} \implies z(j,k)=0.$$

Define $B$ using $y∈V_{jk}$ and the value one. These sets are disjoint
since each row covers the product. They are Menger since fixing the
starting row gives the projection of a closed subset of a Menger factor
times the compact matrix space.

Cover $A$ by fewer than $\mathfrak d$ compact sets missing $B$. Enlarge
their union by allowing arbitrary changes in finitely many initial rows
and changes from one to zero thereafter. This still misses $B$. It is
Menger since each compact set and each choice of starting row gives a
compact set by projection, and there are fewer than $\mathfrak d$ of them.
Apply separation again to cover $B$ by fewer than $\mathfrak d$ compact
sets missing the enlargement.

For each pair $K,L$ of compact sets from the two covers, every $z∈K$
and $w∈L$ have a conflict $z(j,k)=0$, $w(j,k)=1$ in some row $j≥n$,
for each $n$. Compactness bounds $k$ by a function of $n$ for the whole
pair. Choose a nondecreasing $g$ exceeding each of these fewer than
$\mathfrak d$ bounds somewhere. Given $x,y$, use the matrices with zeros
exactly at $x∈U_{jk}$ and ones exactly at $y∈V_{jk}$ respectively.
Take their compact sets and a successful $n$. The conflict gives a
rectangle containing $(x,y)$ with $k≤g(n)≤g(j)$. Thus the initial
segments through $g(j)$ suffice.

## Reproduce the table

```sh
uv run python -m topology_by_example.universes pairs
uv run python -m topology_by_example.universes pairs --csv
```

The CSV gives the name of the model theorem and every rule needed for
the two signs, or the rules proving the implication. A countermodel
must follow from a single existential assertion. Two examples sharing
all thirteen cardinal and tree properties can still differ on $P$ or $Q$.

For each refuted implication, collect the model records witnessing both
signs. Discard conditional witnesses whenever an unconditional one exists.
A minimum hitting set for these lists gives the numbered key. The minimum
is relative to these records and their checked consequences. A model
realising a permitted completion of a partial assignment might shorten the
list, but permitting the completion does not supply such a model.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
