# Where would a topologist want to live?

30 December 2026

The [retrospective](retrospective.md) tells how we came to these sixteen questions and
what we learnt from trying to settle many more.

Give me a compact Hausdorff space with at most continuum many points. I would
like to be able to extract a convergent subsequence from any sequence in it.
If I were looking for counterexamples, I would like this to go wrong even
in a product of two-point spaces.

We can arrange either. We can even make the **same cube**
$2^{\omega_1}$ have the same cardinality, $\mathfrak c=\aleph_2$, in both
worlds. Now ask for something else. Could we make every sequentially compact
dyadic compactum metrizable? The cube is dyadic and nonmetrizable. The very
first thing I asked for has made the second impossible.

Here are the two universes I would choose if each of the sixteen theorems
below counts for one point.

* **For theorems**, take the [open colouring model](../../lean/TopologyByExample/Forcing/OCAZFC/Model.lean)
  with $\mathrm{MA}(\aleph_1)$. It scores **10 out of 16**. Martin's axiom
  at $\aleph_1$ with continuum $\aleph_2$ already suffices. Open colouring
  also settles a [question about homeomorphisms of the Stone–Čech remainder](universe-properties.md#fourteen-properties-without-a-known-translation).
* **For counterexamples**, take the [$Q$-set model with a uniformising tower](../../lean/TopologyByExample/Forcing/GradedFull/Models.lean)
  with a Souslin tree, small meagre uniformity and no partition of Cantor
  space into $\aleph_1$ nonempty closed sets. It scores **1 out of 16**.
  Among its counterexamples are the cube, a Souslin line and a separable
  first countable locally compact normal Hausdorff space with an
  uncountable closed discrete set.

Both constructions give $2^{\aleph_0}=2^{\aleph_1}=\aleph_2$. Neither
requires a large cardinal hypothesis. Both scores are optimal even if we
allow the powers to vary.

What if you care more about normal spaces than about sequences, or want
to know which theorems you would have to sacrifice to keep a particular
one? **Seven choices suffice for every increasing preference. Two suffice
in the opposite direction.**

## Sixteen questions

The first ten are the [original experiment](#ten-questions). The other six
complete the list of [thirteen exact translations](universe-properties.md#thirteen-properties-with-exact-translations),
which omits W, T and K. W and D are logical opposites. We keep both to
let a reader value them differently. With equal weights they contribute
exactly one point between them.

*Small* means of size at most $\aleph_1$. Only in W is this a bound on
a base instead of the space. In C and E the class consists of small
separable first countable locally compact normal Hausdorff spaces.

| Code | What one hopes to prove |
|---|---|
| W | Every countably compact space with a small base is sequentially compact. |
| D | Every sequentially compact dyadic compactum is metrizable. |
| C | Every countably compact member of the class is compact. |
| E | Every member of the class has countable extent. |
| R | Every small Lindelöf space is Rothberger. |
| Z | Every metrizable Rothberger space is countable. |
| T | Every compact Hausdorff space of size at most $\mathfrak c$ is sequentially compact. |
| K | Every hereditarily separable compact Hausdorff space is perfectly normal. |
| O | Every linearly ordered ccc space is separable. |
| M | Every small crowded separable metrizable space is meagre in itself. |
| BN | Every nonmetrizable dyadic compactum contains a copy of $\beta\mathbb N$. |
| X | Every extremally disconnected closed subspace of a separable compact Hausdorff space is ccc. |
| Hu | Every small Lindelöf space is Hurewicz. |
| Me | Every small Lindelöf space is Menger. |
| Co | Every ccc Corson compactum is metrizable. |
| Pa | Every uncountable space with the cofinite topology has a nonconstant path. |

A space is ccc if every disjoint family of nonempty open sets is countable.
Countable extent means that every closed discrete subspace is countable.
A crowded space has no isolated points.

## Which choices survive?

List exactly the affirmative answers in each universe. A set is **maximal**
if gaining any further answer costs one already present. It is **minimal**
if losing any further answer forces a gain elsewhere. These are the two
Pareto frontiers. Every law missing from a list below fails in that example.

| Construction | Affirmative answers | Of 10 | Of 13 | Of 16 |
|---|---|---:|---:|---:|
| Open colouring and Martin's axiom | W C R T K O M Hu Me Co | 7 | 7 | 10 |
| Mathias and Cohen | W E R T K O M X Hu Me | 7 | 7 | 10 |
| Mathias | W E Z T K O M X Hu Me | 7 | 7 | 10 |
| Hechler | D E R T K O M X Hu Me | 7 | 8 | 10 |
| Laver | D E Z T K O M X Hu Me | 7 | 8 | 10 |
| CH and Souslin's hypothesis | D E T O BN X Pa | 4 | 6 | 7 |
| Closed partition and large meagre uniformity | D E T O M X Pa | 5 | 6 | 7 |
| Uniformising tower and a Q-set | D | 1 | 1 | 1 |
| Large splitting number and a Q-set | W M Me | 2 | 2 | 3 |

The **first seven** are the maximal sets. The **last two** are the minimal
sets. Each construction stands for a [particular joint model](#how-to-build-the-examples).
In particular, the Laver entry here differs from the ordinary Laver
iteration over $L$ in the earlier comparison.

For example, if you want **both** countable extent in E and countability
in Z, take the Mathias or Laver construction according to which side of
the cube question you prefer. If you want **paths** in cofinite spaces,
you can keep only seven laws. You still have a choice between finding
$\beta\mathbb N$ in dyadic compacta and making small crowded metric
spaces with a countable dense set meagre.

To use weights, just add them along each list. At the nasty end the whole
calculation is to compare the weight of D with the sum of the weights of
W, M and Me. More generally, if a score can only increase on gaining
theorems, it has a maximum on the first seven and a minimum on the last
two. This includes giving zero weight to questions you don't care about.
For the thirteen alone, **Hechler and Laver tie for first place**.
Both also attain the maximum for the ten and the sixteen.

## Why the list is complete

First, [exactly one of W and D holds](../../content/theorems/small-weight-or-dyadic-metrizability.md).
W says that the splitting number exceeds $\aleph_1$. Since
$\mathfrak s\le\operatorname{non}(\mathcal M)$ and $\mathfrak s\le\mathfrak d$,
W brings M and Me with it. Every set therefore contains one of the two
minimal sets.

For the other direction, the [translations](universe-properties.md#thirteen-properties-with-exact-translations)
give a short case split.

1. **Suppose C holds.** The tower number exceeds $\aleph_1$, so we get W
   and R. We also get an uncountable $Q$-set, losing E and hence X. We
   lose D by W, and Z by applying R to a set of $\aleph_1$ reals. R implies
   Me, whereas Pa implies $\mathfrak d=\aleph_1$ and rules out Me. So Pa
   fails and CH, which implies Pa, fails as well. This leaves at most the
   first list.
2. **Suppose C and Pa both fail.** Co implies C and BN implies Pa, so
   neither survives. Of W and D take the one that holds. At most one of
   R and Z holds, so choose that one if there is one. Keeping all eight
   remaining laws gives one of the next four lists.
3. **Suppose Pa holds.** We lose Me and everything that implies it.
   This removes W, Hu and R, hence also C and Co. Both Z and K imply Hu,
   so they go too. Of the eight questions left we cannot have both BN
   and M, since CH makes $\operatorname{non}(\mathcal M)=\aleph_1$.
   This gives the last two upper bounds.

The seven upper bounds are pairwise incomparable, as are the two lower
bounds. Once we realise them we are done. Settling further combinations
between the bounds cannot change either answer.

## How to build the examples

In all nine constructions except the CH one we take $\mathfrak c=\aleph_2$.
In the four named real-adding constructions and both examples with Pa,
we have $2^{\aleph_1}>\mathfrak c$. This is X. It gives T by the
[cardinality bound for a failure of sequential compactness](../../lean/TopologyByExample/Theorems/TopologicalAlternatives.lean).
In particular, when D holds, the cube from the opening paragraph is now
too large to refute T.

* In the first construction, Martin's axiom gives K and makes
  $\mathfrak t=\mathfrak c$, which gives T.
* For the four choices between W and D and between R and Z, use the
  [iterations without Souslin trees](../../lean/TopologyByExample/Forcing/FarRelationRows/JointRows.lean)
  with [additional stages for points and thin sets](../../lean/TopologyByExample/Forcing/ThinSets/Joint/Result.lean).
  The real-adding stages control $\mathfrak s$, category and Borel's
  conjecture. In all four, $\mathfrak b>\aleph_1$. The extra stages
  supply the [free sequence and point principles](../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/CompactPointsRule.lean)
  that make countably tight compact Hausdorff spaces sequential.
  Together with the bounding number and the [thin set principle](../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/ThinSetRule.lean)
  this gives K. Knowing the cardinal characteristics alone would leave
  this step unjustified.
* For Pa, take [CH with no Souslin trees](../../lean/TopologyByExample/Forcing/NoNewReals/Main.lean)
  or the [partition construction with large meagre uniformity](../../lean/TopologyByExample/Forcing/JointProfiles/Continuum.lean#L328).
  Both have $\mathfrak b=\aleph_1$, refuting K.
* For the two lower bounds take the uniformising tower construction
  above or [the unsplit construction](../../lean/TopologyByExample/Forcing/JointProfiles/Continuum.lean#L458).
  In both we have an uncountable $Q$-set, a Souslin tree,
  $\mathfrak b=\aleph_1$ and $2^{\aleph_1}=\mathfrak c$. The last two facts
  [rule out both K and T](../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/TranslatedPropertyRules.lean).
  In the second construction $\mathfrak s$ is large. Here a counterexample
  to T must have weight greater than $\aleph_1$, by W.

## How much survives on the longer list?

The [27 questions](universe-properties.md) drop W and add twelve more.
The exact optimisation above does not extend automatically. Here is what
the recorded hypotheses of four individual constructions give, counting
only conclusions obtained in that same construction.

| Construction | Yes | No | Unsettled by the recorded rules |
|---|---:|---:|---|
| Open colouring and Martin's axiom | 15 | 10 | A I |
| Hechler | 15 | 8 | L Hp F Tr |
| PFA from a supercompact cardinal | 16 | 10 | I |
| Uniformising tower and a Q-set | 1 | 24 | B V |

The [recorded implications](universe-properties.md#combinations-of-all-the-properties)
allow scores from a minimum of 1 to a maximum of 19. The upper bound is
not known to be sharp here. The last construction leaves just two questions
between us and the lower bound. Must completely normal compact Hausdorff
spaces be sequentially compact (B)? Must a separable sequentially compact
Hausdorff compactum have size at most $\mathfrak c$ (V)? We would need
both counterexamples together. Separate models giving the two failures
would not do.

## What the classification proves

The [Lean proof](../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/Extremes.lean)
has three parts. It proves necessary conditions on the sixteen topological
statements, [classifies both frontiers](../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/Extremes/Patterns.lean)
of those conditions and [constructs one witness per extremum](../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/Extremes/Models.lean).
Each witness is a countable transitive model of ZFC satisfying a
[single closed sentence](../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/Extremes/Hypotheses.lean)
of set theory. Read in the ambient universe, the hypotheses of that
sentence imply exactly the specified sixteen answers. The
[distinction matters](../../lean/TopologyByExample/Forcing/Certificates/Basic.lean).
The topological deductions are Lean theorems in the ambient theory.
We have not formalised their derivations inside each model of ZFC.

The [regression check](../../tests/test_universe_rows.py) independently
computes the frontiers from the recorded rules, requires a simultaneous
witness for each, and checks both tables. The comparison on 27 properties
is a finite calculation on those inputs. To reproduce the checks, run

```sh
(cd lean && lake build --wfail TopologyByExample.OpenProblems.Resolved.UniverseProperties.Extremes)
uv run pytest -n 0 tests/test_universe_rows.py::test_topological_extremes
```

---

## Earlier comparisons

The comparison below, from 22 December 2026, asks a different question
as well. How far apart can we make two universes? On the original ten,
PFA and the iterated Sacks model disagree nine times. The two universes
recommended above disagree eight times. Maximising the number of
counterexamples and maximising disagreement lead to different choices.

The model numbers, external arguments and references below belong to
this earlier comparison.

For maximum disagreement, start with **PFA** and **the iterated Sacks model over $L$**. These are
Model 12 and Model B respectively. They even agree that
$2^{\aleph_0}=2^{\aleph_1}=\aleph_2$. Give a topologist a compact Hausdorff
space with at most continuum many points. Under PFA every sequence has a
convergent subsequence. In B the space can be **infinite, separable and
zero-dimensional, with no nontrivial convergent sequence at all**. It
[need not even contain $\beta\mathbb N$](../../content/spaces/fedorchuk-77-sep-zd/index.md).

If we let the [existing catalogue choose the questions](#what-the-existing-catalogue-favours),
PFA and $L$ are the most sharply opposed pair. Changing CH matters a lot to
that comparison. The first pair keeps the two powers fixed.

There are two worthwhile changes to that first answer.

* For **normal spaces**, I would move to a suitable **Dow–Tall model of
  $\mathrm{PFA}(S)[S]$**. In it the sole obstruction to hereditary
  paracompactness of a locally compact hereditarily normal Hausdorff space is
  a copy of $\omega_1$. Ordinary PFA allows counterexamples. The price is
  paid even by small countably compact spaces.
* For **counterexamples**, I would replace B by the **Judah–Shelah
  $Q$-set model over $L$**. It keeps the small dominating family, Luzin
  and Sierpiński sets, a Souslin tree and the continuum-sized compact example above.
  It also has an uncountable $Q$-set. This buys an uncountable closed
  discrete set in a separable first countable locally compact normal Hausdorff
  space. Neither $L$ nor B allows that.

There is a mathematical obstacle to declaring any one universe the nicest.
Sometimes the *same space* refutes one of two attractive principles, whichever
way its undecided property goes.

### Ten questions

Here is one precise version of the experiment. Give equal weight to each of
ten affirmative statements. I chose questions about compact spaces, separation,
orders and covering properties, with several familiar implications that need
set theory to reverse. The choice is subjective. The bounds for this list are
sharp.

Throughout, **small** means of cardinality at most $\aleph_1$, except in W
where it is the **base** that has this size. In C and E use exactly the same
class of small spaces, namely separable, first countable, locally compact,
normal Hausdorff spaces.

| | What one hopes to prove |
|---|---|
| W | Every countably compact space with a small base is sequentially compact. |
| D | Every sequentially compact dyadic compactum is metrizable. |
| C | Every countably compact member of the class above is compact. |
| E | Every member of that class has countable extent, so its closed discrete subsets are countable. |
| R | Every small Lindelöf space is Rothberger. |
| Z | Every metrizable Rothberger space is countable. |
| T | Every compact Hausdorff space of cardinality at most $\mathfrak c$ is sequentially compact. |
| K | Every hereditarily separable compact Hausdorff space is perfectly normal. |
| O | Every linearly ordered space with the countable chain condition is separable. |
| M | Every small crowded separable metrizable space is meagre in itself. |

A [dyadic compactum](../../content/properties/dyadic.md) is a Hausdorff
continuous image of a Cantor cube, with the empty space also allowed.
[Rothberger](../../content/properties/rothberger.md) means that from each in a
sequence of nonempty open covers we can pick one set so that the chosen sets cover the
space. A crowded space has no isolated points. For M the attraction is the
lower bound on how large a space must be before it can be of second category.

| Model | W | D | C | E | R | Z | T | K | O | M | Yes |
|---|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|---:|
| 4, 6, 8, 12, including PFA | ✓ | – | ✓ | – | ✓ | – | ✓ | ✓ | ✓ | ✓ | **7** |
| Dow–Tall, $\mathrm{PFA}(S)[S]$ | ✓ | – | – | ✓ | ✓ | – | ✓ | ✓ | ✓ | ✓ | **7** |
| 10, $\mathrm{MA}(\aleph_1)$ with large continuum | ✓ | – | ✓ | – | ✓ | – | – | ✓ | ✓ | ✓ | **6** |
| 6b, 7a, $\sigma$-centred axiom and Souslin tree | ✓ | – | ✓ | – | ✓ | – | ✓ | – | – | ✓ | **5** |
| 7b, $\mathfrak p<\mathfrak b,\mathfrak s$ | ✓ | – | – | ✓ | ✓ | – | ✓ | – | – | ✓ | **5** |
| A, finite-support iterated random | – | ✓ | – | ✓ | ✓ | – | – | – | – | ✓ | **4** |
| 5b, Cohen with $2^{\aleph_1}>\mathfrak c$ | – | ✓ | – | ✓ | ✓ | – | ✓ | – | – | – | **4** |
| 11, Laver over $L$ | – | ✓ | – | ✓ | – | ✓ | – | – | – | ✓ | **4** |
| 2, 3, Cohen | – | ✓ | – | ✓ | ✓ | – | – | – | – | – | **3** |
| 9, random algebra | – | ✓ | – | ✓ | – | – | – | – | – | ✓ | **3** |
| 1, 5a, diamond | – | ✓ | – | ✓ | – | – | ✓ | – | – | – | **3** |
| 13, Miller | – | ✓ | – | ✓ | – | – | – | – | – | – | **2** |
| B, iterated Sacks | – | ✓ | – | ✓ | – | – | – | – | – | – | **2** |
| Judah–Shelah over $L$ | – | ✓ | – | – | – | – | – | – | – | – | **1** |

A dash is a counterexample. Each line describes one universe with **all**
the indicated answers. The proof uses ordinary set theory as well as the
formal library. The [verification section](#what-has-been-checked) distinguishes
the two. The numbers and letters cover all 18 [library constructions](../../src/topology_by_example/forcing_discovery.py).
A row describes the particular construction, and conclusions may use more
than the axiom in its name. For A, B, Cohen (2), random, Laver and Miller take
length or multiplicity $\omega_2$ over $L$. Model 3 adds $\aleph_\omega$
Cohen reals instead.

Read across from PFA to B. **All seven yeses become counterexamples**, and
two of the three failures turn into theorems. The two worlds **disagree on
nine questions**, agreeing only that Z fails. This is as far apart as any
two models can be on this list. Miller ties B even though it has neither
Luzin nor Sierpiński sets. I favour B for the variety of counterexamples
available together.

The Judah–Shelah model does something different. It gives **nine failures**.
It agrees with PFA on two of them, E and Z. To get as many counterexamples as
possible, one has to give up being as different from PFA as possible.
There is an [exact criterion](#what-it-takes-to-reach-each-end) for those
nine failures, independent of how the model is built.

### Why one through seven?

**W versus D.** Take $2^{\omega_1}$. It has weight $\aleph_1$ and is a
nonmetrizable dyadic compactum. If it is sequentially compact it refutes D.
Otherwise it refutes W. In fact [exactly one of W and D holds](../../content/theorems/small-weight-or-dyadic-metrizability.md).
When the splitting number $\mathfrak s$ is large, thin a sequence to make
membership in every basic open set eventually constant. A cluster point must
then be a limit. When $\mathfrak s=\aleph_1$, a splitting family gives a bad
[sequence in the cube](../../content/theorems/cantor-cube-splitting-number.md), which embeds as a closed subspace of every nonmetrizable
dyadic compactum.

**C versus E.** Here there are two genuinely different spaces. The
[compactness law C](../../content/theorems/small-normal-compactness.md) says
exactly that $\mathfrak t>\aleph_1$. The [extent law E](../../content/theorems/small-normal-extent.md)
says exactly that there is no uncountable $Q$-set in Cantor space, a set
every subset of which is relatively $F_\sigma$. If $\mathfrak t>\aleph_1$,
[Rothberger’s theorem](../../content/theorems/pseudo-intersection-and-tower-at-aleph-one.md)
gives $\mathfrak p>\aleph_1$. Now **every** set of $\aleph_1$ reals in
Cantor space is a [$Q$-set](../../content/theorems/small-normal-incompatibility.md).
So C rules out E. Also C implies W since
[$\mathfrak t\le\mathfrak s$](../../content/theorems/tower-number-le-splitting-number.md).

The [two failures can coexist](../../content/theorems/small-normal-both-fail.md).
A tower of length $\omega_1$ gives the [Franklin–Rajagopalan example](../../content/spaces/franklin-rajagopalan-initial/index.md),
even sequentially compact and noncompact. An uncountable $Q$-set gives a
completely normal [branch space](../../content/theorems/small-normal-extent.md)
with an uncountable closed discrete set. They have to be different examples,
since a countably compact space cannot contain such a closed set.

One can make E a statement entirely about compact spaces, without a bound on
their size. It is equivalent to [countable spread in every separable,
completely normal, Fréchet–Urysohn compact Hausdorff space](../../content/theorems/compact-spread-and-small-normal-extent.md).
The word *closed* drops out. The one-point compactification of a branch space
is Fréchet–Urysohn for **any** set of branches. Only complete normality needs
the $Q$-set hypothesis.

**R versus Z.** An $\aleph_1$-sized subspace of Cantor space is metrizable
and Lindelöf. R makes it Rothberger, contradicting Z. In the other direction
[Borel’s conjecture gives Z](../../content/theorems/borel-conjecture-rothberger-images.md)
by applying the result on continuous images to the identity map.

Thus at least three statements fail, and at least one succeeds. A model
achieving seven still gets to choose between mutually exclusive theorems.
The two leading rows choose differently on C and E. In particular, improving
one of those rows by keeping every yes and adding one more is impossible.
The last row has only D. Every model with nine failures must look exactly
like this, since W would bring M with it.

**Why can’t two worlds disagree on all ten?** Look at C, Z and the *failure*
of M. [At most one of these three can hold](../../content/theorems/small-normal-compactness-rothberger-category.md).

* C implies R, since $\mathfrak p>\aleph_1$ makes [small Lindelöf spaces
  Rothberger](../../content/theorems/lindelof-rothberger-below-pseudo-intersection.md).
  Thus C precludes Z.
* C implies W, which implies M by
  [$\mathfrak s\le\operatorname{non}(\mathcal M)$](../../content/theorems/splitting-number-le-meagre-uniformity.md).
* Failure of M forces $\operatorname{non}(\mathcal M)=\aleph_1$, hence
  [$\mathfrak b=\aleph_1$](../../content/theorems/meagre-uniformity-aleph-one-implies-bounding-number-aleph-one.md).
  A [bounding scale](../../content/theorems/bounding-scale-rothberger.md)
  now gives an uncountable metrizable Rothberger space, contradicting Z.

Two worlds together can realise at most two of the three. At least one is
false in both. PFA and B attain the resulting bound of nine disagreements.
Even Model 4 and B suffice, without assuming a large cardinal.

**What if some questions matter more?** Give each question any strictly
positive weight. Every universe maximising disagreement with PFA has
**the pattern of B or Laver**. Indeed PFA affirms M and denies Z.
Since Z implies M, every universe agrees with PFA on at least one of these
two. B agrees just on Z and Laver just on M. Thus the most one can gain
is the total weight less the cheaper of those two agreements. If Z matters
less, take B. If M matters less, take Laver. If Z and M have equal
weight, the two tie.

For maximising the weight of theorems the answer is stable too, within
limits. If W counts at least as much as D and R at least as much as Z,
one can have the preferred side of both pairs, the preferred side of C
versus E, and **all four** remaining laws. Choose PFA if C matters more
and Dow–Tall if E matters more. For minimising the weight of theorems the
Judah–Shelah example wins whenever D costs at most W and M together. Every
model without D has both W and M.

### What it takes to reach each end

We can dispense with the names of forcing constructions.

* **All seven PFA successes.** At $\mathfrak c=\aleph_2$ it suffices and is
  necessary that $\mathfrak t>\aleph_1$ and there be **no compact S-space**.
  The first condition is C, giving W, R and M. It makes $\mathfrak t=\mathfrak c$,
  giving T. The second condition is K, and K implies O by the
  [Souslin-tree argument below](#why-the-souslin-tree-extension-still-satisfies-t).
* **Counterexamples to all seven.** In arbitrary cardinal arithmetic the
  exact conditions are
  $2^{\aleph_1}=\mathfrak c$, $\operatorname{cov}(\mathcal M)=
  \operatorname{non}(\mathcal M)=\aleph_1$, and a nonseparable ccc ordered
  space. Indeed the last three conditions are precisely the failures of R,
  M and O. The small uniformity number forces both $\mathfrak b$ and
  $\mathfrak s$ down to $\aleph_1$. This rules out W and C. The compactified
  strong S-space rules out K. The power equality makes $2^{\omega_1}$ small
  enough to refute T, and a strict inequality would give T.
* **[All nine counterexamples](../../content/theorems/simultaneous-counterexamples.md).**
  In the preceding test **replace the power equality by the existence of an
  uncountable $Q$-set**. The latter already implies the equality and says
  exactly that E fails. Z fails automatically since M fails.

Thus once the two powers are fixed at $\aleph_2$, the bad end of the
seven questions needs only the two small category numbers and a Souslin
line. B and Miller disagree about Luzin and Sierpiński sets. B and the
Judah–Shelah model agree about both, yet differ over uncountable $Q$-sets.

### Choosing the good world

**How far does ordinary Martin’s axiom go?** Already
$\mathrm{MA}(\aleph_1)+\mathfrak c=\aleph_2$ suffices for the first row.
It makes $\mathfrak p$, $\mathfrak t$ and $\mathfrak s$ equal to $\mathfrak c$.
This gives W, C and [T](../../content/theorems/tower-number-continuum-compact-t2-card-at-most-c-implies-sequentially-compact.md).
The covering and uniformity numbers of the meagre ideal are large, giving
[R](../../content/theorems/not-meagre-covering-aleph-one-lindelof-aleph-one-implies-rothberger.md)
and [M](../../content/theorems/not-meagre-uniformity-aleph-one-crowded-separable-metrizable-aleph-one-implies-not-second-category.md).
Use the [compact S-space theorem](../../content/theorems/ma-aleph-one-compact-t2-hereditarily-separable-implies-perfectly-normal.md)
for K and [the ordered-space theorem](../../content/theorems/ma-aleph-one-linearly-orderable-ccc-implies-separable.md)
for O. This route needs no large cardinal.

**Why pick PFA?** Seven answers leave a great deal undecided. In Model 6,
even with the same seven successes, the [Nyikos–Soukup–Veličković compactum](../../content/spaces/nsv-gamma-n-compact/index.md)
is separable and completely normal and fails countable tightness. Model 8
already rules out [the tower used to build it](../../lean/TopologyByExample/Forcing/OCAZFC/Independence.lean#L36).
PFA gives much broader theorems. It rules out S-spaces and makes every
countably tight compact Hausdorff space sequential, as reviewed in
[Dow, pp. 1–2](https://webpages.charlotte.edu/~adow/pfaSMoore.pdf).
To strengthen the forcing axiom in the same direction one can take
[Martin’s Maximum](https://shelah.logic.at/files/95746/263.pdf), which includes
all proper forcings. The standard relative consistency constructions here
start with a supercompact cardinal.

**Why move away from full PFA?** Look at the branch space given by the failure
of E. It cannot be paracompact, since the uncountable closed discrete set
would then expand to disjoint nonempty open sets in a separable space. It
contains no copy of $\omega_1$. In any putative copy, isolated nodes contribute
only countably many points. A tail would therefore consist of tips and be
discrete. This gives a locally compact hereditarily normal counterexample
under PFA.

In a suitable model obtained by restricting the forcing axiom to posets
preserving a coherent Souslin tree $S$ and then forcing with $S$, that
counterexample is impossible. [Dow and Tall, Theorem 2.4](https://doi.org/10.4153/CJM-2017-006-x)
give exactly the hereditary paracompactness criterion stated at the start.
Their Lemma 2.7 also gives hereditary Lindelöfness for separable hereditarily
normal compacta. Theorem 4.5 and Corollary 4.6 give a further option, a model
of $\mathrm{MM}(S)[S]$ in which **every locally compact normal Hausdorff
space is collectionwise Hausdorff**. The [compact Hausdorff study](../../monographs/02-compact-hausdorff/chapters/05e_open_problems_lineage.tex)
explains why such criteria remove whole families of possible examples.

**Two unavoidable qualifications.** [Moore’s L-space](https://arxiv.org/abs/math/0501524)
is hereditarily Lindelöf and nonseparable in ZFC. Even the Efimov phenomenon
survives the two leading rows. Both have $\mathfrak b=\mathfrak c$, which
[Dow and Shelah](https://shelah.logic.at/files/203643/Sh-984.pdf) show suffices
for an infinite compact Hausdorff space containing neither a nontrivial
convergent sequence nor a copy of $\beta\mathbb N$. By T it has to have
**more than continuum many points**. In fact in the first row it has at
least $2^{\mathfrak c}$ points by the bound $2^{\mathfrak t}$ for failure
of sequential compactness.

### Choosing the bad world

**Why not just take $L$?** If the aim is a counterexample *with countable
tightness*, I would. Diamond gives [Fedorchuk’s hereditarily separable
compactum](../../content/spaces/fedorchuk-compactum/index.md) with no nontrivial
convergent sequences. It also gives [Ostaszewski’s compactification](../../content/spaces/ostaszewski-compactification/index.md),
countably tight and sequentially compact but not sequential. Yet CH makes
$\mathfrak t=\mathfrak c$, so T holds. It also rules out uncountable $Q$-sets.
There are only $\mathfrak c$ codes for $F_\sigma$ sets and more than that
many subsets of a set of size $\aleph_1$ under CH.

**What A and B change.** The [four-model comparison](../../content/theorems/four-models-diagonal-regrouping.md)
puts Cohen, random, A and B on the same footing. In all four,
$$
\mathfrak b=\mathfrak s=\mathfrak t=\aleph_1,\qquad
2^{\aleph_1}=\mathfrak c=\aleph_2,
$$
and there is a normal binary Souslin tree. The same six assertions fail
throughout.

* The [Cantor cube](../../content/spaces/cantor-cube-omega-one/sequentially-compact.md)
  defeats both W and T. The continuum-sized Fedorchuk example makes the failure of T
  much worse.
* The initial Franklin–Rajagopalan space defeats C.
* The [scale together with the finite sets](../../content/theorems/bounding-scale-rothberger.md)
  defeats Z.
* [Todorčević’s strong S-space](../../content/spaces/todorcevic-strong-s-space/index.md)
  has a [one-point compactification](../../content/spaces/one-point-todorcevic-strong-s/index.md)
  which is hereditarily separable and fails first countability. A perfectly
  normal compact Hausdorff space is first countable, so K fails.
* The [Souslin line](../../content/spaces/suslin-line/index.md) defeats O.
  Its [compact interval](../../content/spaces/compact-suslin-interval/index.md)
  is even perfectly normal, connected, locally connected and nonseparable.

Outside the list there is also a **hereditarily separable, collectionwise
normal space of size $\aleph_1$ whose product with $[0,1]$ is not normal**.
Apply [Rinot and Shalev, Theorems A and D](https://arxiv.org/pdf/2104.09150#page=2)
with $\lambda=\omega$ to the Souslin tree. This is a Dowker space.

All four combinations of R and M occur. In fact these are **exact tests**
for the two category numbers in every universe.
$$
\mathrm R\ \Longleftrightarrow\ \operatorname{cov}(\mathcal M)>\aleph_1,\qquad
\mathrm M\ \Longleftrightarrow\ \operatorname{non}(\mathcal M)>\aleph_1.
$$
The first follows from the [least size of a non-Rothberger subspace of
Baire space](../../content/theorems/meagre-covering-non-rothberger.md) and
the same lower bound for all Lindelöf spaces. For the second, use
[completion](../../content/theorems/not-meagre-uniformity-aleph-one-crowded-separable-metrizable-aleph-one-implies-not-second-category.md)
in one direction and [a crowded second-category subspace of Baire space](../../content/theorems/meagre-uniformity-aleph-one-crowded-second-category-baire.md)
in the other. Countable spaces are Rothberger, and countable crowded
metrizable spaces are meagre in themselves.

In these four models we get stronger witnesses. When $\mathfrak d=\aleph_1$
there is an [uncountable non-Menger subspace of Baire space of size $\aleph_1$](../../content/theorems/dominating-number-aleph-one-non-menger-baire-subspace.md),
which refutes R. A [Luzin set](../../content/theorems/luzin-set-topological-profile.md)
yields a crowded metrizable Rothberger example of size $\aleph_1$ of second
category in itself, refuting M and Z. In the random algebra model even though
Luzin sets disappear, the ground-model Rothberger example stays Rothberger
by [Scheepers and Tall, Theorem 15](https://www.math.toronto.edu/tall/publications/ScheepersTall.pdf).
It stays uncountable by ccc. Thus Z fails there too.

Model A agrees with PFA on both category tests and fails all six statements
above. B gives the opposite category answers. B also has a perfectly normal
countably compact noncompact space, by the parametrized diamonds of
[Moore, Hrušák and Džamonja, Proposition 5.1 and Theorems 5.2 and 6.6](https://arxiv.org/pdf/math/0608641).
Indeed $\operatorname{non}(\mathcal M)=\aleph_1$ puts their countable-partition
splitting invariant at $\aleph_1$, and the iterated Sacks model supplies the
corresponding diamond. This is another route to an Ostaszewski space even
though ordinary diamond fails.

**How to lose E as well.** Use the iteration in
[Judah and Shelah, §1, Theorem 1.6](https://shelah.logic.at/files/95365/336.pdf).
It first prepares a sequence of almost disjoint sets and then codes subsets
of $\omega_1$ by partial binary functions. Its final family of reals is an
uncountable $Q$-set. The whole iteration is proper and has the **Sacks
property**. The latter gives ground-model bounds on functions in
$\omega^\omega$ and ground-model covers for new meagre and null sets
([Geschke and Quickert, Lemma 31](https://wwwp2.math.uni-hamburg.de/home/geschke/papers/OnSacks_main.pdf)).
Consequently the old dominating family still dominates, and the old Luzin
and Sierpiński sets still work. For the Luzin argument one can use a countable
union of old nowhere dense sets, since its intersection with the old Luzin set
is countable. Start over $L$ and use the tree preservation argument below.

The result has $\mathfrak d=\aleph_1$ and $\mathfrak c=\aleph_2$
([Banakh, Machura and Zdomskyy, Theorem 4(5)](https://arxiv.org/pdf/1306.0204)).
The $Q$-set forces $2^{\aleph_1}=\mathfrak c$ by counting $F_\sigma$ codes.
Any real-line $Q$-set can equally be taken in Cantor space, by removing the
rationals and embedding the irrationals in $2^\omega$. Now all eight failures
from B go through, and the $Q$-set gives the ninth.

This is a replacement for B. Simply adding reals over B would require
checking every preservation argument again. The common Sacks property
explains the shared examples, while **being the iterated Sacks model** has
stronger consequences than that property.

### What the existing catalogue favours

Suppose the examples and theorems themselves get to choose the questions.
The **largest recorded split is between PFA and $L$**. In fact $L$ has
the most supported implications *and* nearly the most counterexamples.

I took every conditional implication page with a Lean proof and no side
conditions on the space, dropped the set-theoretic assumptions from the
question being asked, and identified implications forbidding exactly the
same assignment of properties. This turns 86 pages into 79 questions.
For instance CH and $\mathfrak t=\mathfrak c$ give two proofs of T, which
counts once.

For each model I used only the recorded hypotheses and their consequences
under the catalogue's axiom implications. A yes means the available rules
propositionally entail the implication. A no requires a **named space**
available in that model with all hypotheses and the opposite conclusion.
The search includes requirements inherited from the ingredients of a
construction. A blank in our knowledge counts neither way. This is a
snapshot of the library on 22 December, before further examples or rules
are added. These are lower bounds on what a topologist could prove in the
models.

| Selected models | Supported | Counterexamples | Undecided by search |
|---|---:|---:|---:|
| 1, $L$ | 40 | 37 | 2 |
| 5a, CH with large $2^{\mathfrak c}$ | 31 | 38 | 10 |
| 12, PFA | 37 | 14 | 28 |
| 4, $\mathrm{MA}(\aleph_1)$ | 29 | 14 | 36 |
| A, iterated random | 17 | 18 | 44 |
| B, iterated Sacks | 14 | 18 | 47 |

Of the 79 questions, 56 have a yes somewhere and a no somewhere.
Among the 153 pairs of models the largest number of disagreements is
**46**, with 32 implications going the way of PFA and 14 the way of $L$.
PFA versus 5a comes next with 45. The extra failure in 5a compared with $L$
is [a cardinal arithmetic bound](../../content/theorems/gch-cardinality-less-than-2-to-c-implies-cardinality-at-most-c.md).
The extra disagreement of PFA with $L$ comes from
[a covering theorem under GCH and diamond for stationary systems](../../content/theorems/gch-diamond-stat-countably-paracompact-submetacompact-implies-meta-lindelof.md).
The Cantor-tree Mrówka space on a $Q$-set witnesses its failure under PFA.

Here is a small collection of examples witnessing **every one** of those 46
disagreements.

* In $L$ take [Kunen’s Corson compactum](../../content/spaces/kunen-ch-corson-compactum/index.md),
  the [compact Souslin interval](../../content/spaces/compact-suslin-interval/index.md),
  the [countable power of the figure-eight](../../content/spaces/countable-power-figure-eight/index.md),
  [Fedorchuk’s compactum](../../content/spaces/fedorchuk-compactum/index.md),
  the [Cantor duplicate with a fan point](../../content/spaces/duplicate-fan/index.md),
  [the plane with rational pairs removed](../../content/spaces/irrational-coordinate-plane/index.md)
  and [the Klein bottle times the real projective plane](../../content/spaces/klein-bottle-cross-rp2/index.md).
* Under PFA take [the Stone–Čech compactification of discrete $\omega_1$](../../content/spaces/stone-cech-omega-one/index.md),
  [the Mrówka space](../../content/spaces/mrowka-qset/index.md),
  [cofinite $\omega_1$](../../content/spaces/cofinite-omega-one/index.md),
  [the $\omega_1$-Arens–Fort space](../../content/spaces/omega-one-arens-fort/index.md)
  and [$\aleph_2$ indiscrete blocks of $\aleph_1$ points](../../content/spaces/indiscrete-blocks-aleph-two-omega-one/index.md).

Seven and five are the minimum numbers of **recorded witnesses**. In each
direction one can pick that many questions whose lists of witnesses are
pairwise disjoint. This says nothing about how few spaces might suffice
with additional proofs or constructions.

The repetition matters. Under $\neg\mathrm{CH}$ a Hausdorff space of
size $\aleph_1$ [admits no nonconstant path](../../content/theorems/not-ch-cardinality-aleph-one-t2-implies-totally-path-disconnected.md).
This has many consequences for its fundamental group and homology. Under
CH the perfectly ordinary product of the Klein bottle and the real
projective plane counts against PFA's conclusions **thirteen times**.
In fact **all 19** questions mentioning the property “cardinality
$\aleph_1$” contribute to the 46 disagreements. Drop them and PFA versus
$L$ still leads, with 27 disagreements on 60 questions. Drop every
question mentioning a property whose ID begins with `cardinality-` and the
same pair still leads. Among the remaining 49 questions, 13 go the way
of PFA and 8 the way of $L$. This filter applies to the questions only.
It leaves all proofs and witnesses available.

We can also restrict the *models*. Among pairs with the same recorded
$2^{\aleph_0}=2^{\aleph_1}=\aleph_2$, the largest split the search sees
is eight. Sixteen of those 55 pairs attain it. For PFA and B, the compact
Souslin interval accounts for six of the eight, the Cantor cube for one
and the one-point compactification of the strong S-space for one. This is
why I would also ask the ten questions above. In particular D and Z are
absent from the 79 conditional implications.

To reproduce this comparison run any of the following commands.

```sh
uv run tools/forcing_discovery.py compare
uv run tools/forcing_discovery.py compare 12 1
uv run tools/forcing_discovery.py compare 12 B
uv run tools/forcing_discovery.py compare --format json
```

The [comparison code](../../src/topology_by_example/forcing_comparison.py)
returns the original page IDs, the clauses used for each positive inference,
the full witness lists and the disjoint lists certifying the lower bounds.
The propositional calculations use the SAT solver and the library's
derivation of space properties. They do not create new Lean declarations.

### Details behind the comparison

#### Why E holds in the other extensions

In B and the Laver and Miller models, the proper countable-support iterations
of Borel forcings satisfy the hypotheses of [Moore, Hrušák and Džamonja, Theorems
6.6 and 6.16](https://arxiv.org/pdf/math/0608641). The three forcings split
into two copies of themselves. The invariant for $\diamondsuit(\mathbb R,\ne)$
is countable, so the corresponding parametrized diamond holds and excludes
uncountable $Q$-sets. By Theorems 6.15 and 6.16 the last step of
$\mathrm{PFA}(S)[S]$ also gives this diamond and forces
$\mathfrak t=\aleph_1$. This explains exactly the exchange of C for E.

For Cohen, random and A one can count possible traces in an intermediate
model. If an uncountable $Q$-set exists, take an $\omega_1$-sequence of
distinct members. Each real has a name with countable support, so this
sequence belongs to an intermediate model $V_0$ after a bounded initial
segment. For Cohen simply move the at most $\aleph_1$ coordinates used to
the front by a permutation. This handles Model 3 even if they were originally
unbounded. In A include the supports of the real codes in the conditions
recursively. The initial segment has a dense set of size at most $\aleph_1$,
by CH in the ground and the countable codes for names, and is ccc.
Thus $V_0$ still satisfies CH. Write $Q$ for the range of the sequence.

In $V_0$ there are more than $\aleph_1$ subsets of $Q$. If a particular
one, $Y$, becomes relatively $F_\sigma$, there are a tail condition and
a name for a real coding an $F_\sigma$ set whose trace on $Q$ the condition
forces to be $Y$. They can be put together in a complete subforcing on
countably many coordinates. For Cohen this is restriction of the product.
For the random algebra, Fubini identifies the quotient after the initial
segment with the random algebra on the remaining coordinates in $V_0$.
Use countable coordinate supports for measurable sets modulo null sets.
The algebra on the restricted coordinates embeds
completely since countable maximal antichains still cover modulo null sets.

For A, retain all coordinates in the hereditary countable support of the
condition and the nice name. The finite-support iteration of random forcing
on these coordinates is a complete subiteration. To see this, at a retained
successor use the fact that the random algebra of the smaller intermediate
extension embeds completely in that of the larger. A countable maximal
antichain of Borel codes stays disjoint and conull by absoluteness of their
measures. At an omitted successor compose with the initial-segment embedding.
At a limit, a given full condition lives below some earlier stage. Restrictions
of a maximal antichain of the subiteration to that stage are predense in the
smaller initial segment, hence in the full one by induction. After finding
a compatible restriction one appends the rest of that antichain member.
This proves completeness. Use nice names for real codes, taking the whole
space as the default for an invalid or null code. Validity, positivity and
order for the Borel codes are absolute. The names therefore restrict along
these embeddings once all their dependencies are included. Nice names use
countably many conditions and each condition uses finitely many earlier names
for real codes. Closing under these dependencies keeps the support countable.

The trace on the fixed ground set $Q$ is absolute after passing to a larger
extension. Thus the restricted condition already forces this trace in the
subforcing. Relabel the countably many coordinates, preserving their order
in A. In $V_0$ there are only $\aleph_1$ possible countable order types and
for each only $\aleph_1$ pairs of conditions and nice real names, using
dense presentations of size at most $\aleph_1$ and CH. Each such pair
can force at most one ground trace. This misses some $Y\subseteq Q$ in
$V_0$, as claimed.

#### Why the Souslin-tree extension still satisfies T

In the ground satisfying $\mathrm{PFA}(S)$ we have
$\mathfrak c=2^{\aleph_1}=\aleph_2$ by [Dow and Tall, §3](https://doi.org/10.4153/CJM-2017-006-x)
and $\mathrm{MA}(\aleph_1)$ for $\sigma$-centred posets, since these
preserve $S$. Hence $\mathfrak p=\mathfrak t=\mathfrak b=\mathfrak s
=\mathfrak c$. The covering and uniformity numbers for category are also
large, by applying the axiom to the countable Cohen poset and using
$\mathfrak b\le\operatorname{non}(\mathcal M)$.

Forcing with $S$ is ccc and adds no reals. To decide a real, go above the
levels of countably many countable maximal antichains. Every new family
of $\aleph_1$ reals is contained in an old one of that size, by taking the
countably many possible values at each index. Thus the large splitting,
bounding and category numbers survive, using Borel meagre hulls for covering.
This gives W, R and M. By [Dow, pp. 1–2](https://webpages.charlotte.edu/~adow/pfaSMoore.pdf)
there are no compact S-spaces, giving K. Indeed a compact Hausdorff space
is hereditarily Lindelöf exactly when it is perfectly normal. In one
direction shrink neighbourhoods and take a countable subcover to express
each open set as a countable union of closed sets. In the other direction
those closed sets are compact.

Absence of compact S-spaces also gives O, since a nonseparable ccc ordered
space gives a Souslin tree and such a tree gives a compact S-space
([Dow, pp. 1–2](https://webpages.charlotte.edu/~adow/pfaSMoore.pdf)). For the
first implication, a maximal disjoint family of separable open intervals is
countable, so its union cannot be dense. Take an open interval with no
separable nonempty open subinterval, then split each interval at one internal
point into its two open halves. At countable limits take the nonempty
interiors of intersections along branches. The ccc keeps levels countable.
At any countable stage there is an open interval avoiding all the earlier
cut points. It survives every earlier split and limit, giving height
$\omega_1$. An uncountable chain would give uncountably many disjoint open
intervals from the discarded siblings.

For T the tower argument has ceased to apply. Instead, recall the
[dense-family criterion](../../content/theorems/compact-dense-families-sequences.md).
A family of infinite subsets of $\mathbb N$ is dense if every infinite
set has an infinite subset in the family. In the ground a free ultrafilter
can [meet any $\mathfrak t$ dense families](../../content/theorems/tower-number-dense-families.md)
simultaneously, by containing a member of each.

For a list of $\mathfrak c$ names $\dot D_i$ forced to be dense, use in
the ground the families
$$
D_{i,s}=\{A\in[\omega]^\omega:\text{some extension of }s
\text{ forces } A\in\dot D_i\},\qquad s\in S.
$$
Each is dense since the forcing adds no reals. There are just
$\mathfrak c$ of them. A ground ultrafilter meeting all of them stays an
ultrafilter and meets each interpreted $D_i$, by density below every
condition. This argument also works below a condition forcing the list to
have the required properties.

If $(x_n)$ in a compact space of size at most $\mathfrak c$ had no
convergent subsequence, for each $x$ the sets of indices on which the
sequence avoids some neighbourhood of $x$ would form a dense family.
Choose a free ultrafilter meeting them all. Its image has a limit by
compactness, contradicting the requirement at that very point. This proves
T, even without Hausdorffness. Compare the lower bound by the Novák number
of $\omega^*$ in [Bella and Nyikos, pp. 11–13](https://people.math.sc.edu/nyikos/B4.pdf).

#### Keeping a Souslin tree in the Judah–Shelah construction

This is an extra argument using the fusion in
[Judah and Shelah, pp. 824–827](https://shelah.logic.at/files/95365/336.pdf#page=5).
The Sacks property alone would be insufficient, since forcing with a Souslin
tree adds no reals and destroys that tree.

Write $P$ for the full iteration and $T$ for a ground normal binary Souslin
tree. Take a countable $N\prec H_\theta$ containing the construction, $T$
and the starting condition, and put $\delta=N\cap\omega_1$. By
[Miyamoto, Proposition 1.1(3)](https://matwbn.icm.edu.pl/ksiazki/fm/fm142/fm14234.pdf)
it suffices to arrange that the fusion $p_\infty$ makes
$(p_\infty,t)$ generic for $N$ in $P\times T$ for every $t\in T_\delta$.
The proof of sufficiency allows the extra fixed parameters in $N$.

Schedule every pair $(D,t)$ of a dense open subset of $P\times T$ in $N$
and a node $t\in T_\delta$ at some finite fusion stage. There are only
countably many pairs. Keep all the original requirements, including the
enumeration of ordinal names. At a stage the published construction has
finitely many variants, obtained by filling reserved holes in finitely many
partial binary functions. Use the domain bound $\operatorname{dom} h
\subseteq^* A_i$ modulo finite sets, as in the finite changes on p. 825.
It leaves the least such $i$ unchanged when finitely many bits are filled
or erased. For **each** variant, at the point where a
strengthening deciding the prescribed names is chosen, do the following.

1. Let $p^*\in N$ be the currently filled variant. The set of $s\in T$
   for which some $q$ extending $p^*$ decides the prescribed names and has
   $(q,s)\in D$ is dense in $T$ and belongs to $N$. A maximal antichain
   inside it chosen in $N$ is countable and contained in $N$. Its member
   compatible with $t$ lies strictly below $t$ in the tree. Choose the
   corresponding $q$ in $N$ by elementarity.
2. Erase the reserved bits as in the finite decision argument of Theorem
   1.6. More precisely, retain the new zeroth coordinate and mix names at
   every later coordinate $\alpha$. Where $q\upharpoonright\alpha$ is in
   the intermediate generic, take $q(\alpha)$ with that coordinate’s
   reserved bits erased. Elsewhere keep the previous unfilled value, using
   the trivial value off its support. This mixing can be done in $N$.
   The partial functions admit finite changes and the reserved holes were
   free before the variant was filled. Thus the result extends the unfilled
   condition and keeps the original fusion requirements.
3. To check predensity, extend any condition below the fusion to decide
   the finitely many reserved bits of this stage. It then extends the
   recorded $q$ for its variant. Indeed, induct on the iteration coordinates.
   Off the reserved bits it extends the erased condition, and on them the
   filled values agree. The induction at earlier coordinates justifies
   evaluating the later names under the recorded condition. At limits the
   order is coordinatewise. Every extension of $t$ extends the paired $s$,
   giving compatibility with a member of $D\cap N$.

Here is more detail on the limit of this fusion. Also schedule all pairs
$(\beta,j)$ with $0<\beta\in N\cap\omega_2$ and $j<\delta$. At the
corresponding stage require $i(q(\beta))>j$ in each filled variant,
where $i$ is the index in Definition 1.2. This is dense by Lemma 1.3.
After erasing the bits, the function still codes $a_j$ almost everywhere.
In the generic up to $\beta$ use the matching variant for the earlier bits,
as in step 3. Thus the union at $\beta$ meets the coding requirements for
every $j<\delta$.

When using Lemma 1.7 choose each fresh reserved integer outside the finitely
many earlier $A_{\alpha_m}$ in the fusion schedule as well. Its proof on
p. 827 avoids a finite union of these almost increasing sets, and one can
enlarge that union. The complement of the reserved integers therefore
contains each earlier $A_i$ modulo finite sets, since the $\alpha_m$ are
cofinal in $\delta$. Take this complement as $A_\delta$. Each coordinate
eventually joins the finite sets of coordinates being protected, so the
domain of its union is almost contained in $A_\delta$. These two facts give
a condition at the limit, as in the proof of Theorem 1.6.

This supplies the required product genericity. In particular the old tree
still gives a Souslin line. The proof uses the reserved-bit construction
for the **whole** iteration and makes no assumption that the individual
coding posets are proper in isolation.

#### The Laver comparison

Model 11 illustrates why someone interested in subsets of the real line
might choose a different universe. [Borel’s conjecture](../../content/theorems/borel-conjecture-laver.md)
gives Z, at the cost of R. In the Laver model
[$\mathfrak s=\aleph_1<\mathfrak b$](https://webpages.charlotte.edu/~adow/LaverEfimov.pdf),
so W, C and T fail while D and M hold, using $2^{\aleph_1}=\mathfrak c$.
E was checked above.

For K and O, a ground Souslin tree $T$ survives. Here are details of the
single-step argument, after which [Miyamoto’s Lemma 1.2 and limit induction](https://matwbn.icm.edu.pl/ksiazki/fm/fm142/fm14234.pdf)
apply to this fixed tree. For a dense open $D$ in Laver forcing times $T$, force first
with $T$. It adds no reals, so Laver forcing is unchanged. The section
$D_G=\{q:\exists s\in G,\ (q,s)\in D\}$ is dense open.

Given a Laver tree $p$ and $n<\omega$, there is a refinement preserving
the stem and the first $n$ splitting levels, with a countable front of
subtrees in $D_G$. To see this below any one node at the retained level,
mark a node if some refinement with that stem belongs to $D_G$. Close the
marking transfinitely by marking nodes with infinitely many marked children.
An unmarked root would yield a Laver tree of unmarked nodes, contradicting
density. Pruning along decreasing marking ranks down to original marks
and grafting their witnessing trees gives the front.

The refinement, front, subtrees and countably many witnessing nodes of $T$
can all be decided by strengthening a tree condition, since their data
are coded by a real using a ground numbering of $T$ by $\omega_1$ and the
boundedness of countable sets of countable ordinals. Take the deciding node
above all the recorded witnesses on the branch. So the tree conditions
below which such ground witnesses work are dense. As in the preceding
argument take a countable elementary submodel and a scheduled $(D,t)$.
Choose a member of a maximal antichain of these conditions in the submodel
below $t$, and choose its witnesses in the submodel. Use that refinement
at fusion step $n$. The front ensures predensity below the fusion paired
with $t$. This proves preservation by the product criterion. Thus O fails
and the compact S-space consequence of a Souslin tree cited above refutes K.

#### Miller without Luzin sets

The [Miller iteration](../../lean/TopologyByExample/Forcing/Miller/Model.lean)
has $\mathfrak b=\aleph_1<\mathfrak d$. More tellingly, [Moore, Hrušák
and Džamonja, Theorems 4.7 and 7.12](https://arxiv.org/pdf/math/0608641#page=28)
give $\operatorname{non}(\mathcal M)=\operatorname{non}(\mathcal N)=\aleph_1$,
the corresponding parametrized diamonds, a Souslin tree, and the absence
of Luzin and Sierpiński sets. Thus K, O and M fail. Also
$\mathfrak s\le\operatorname{non}(\mathcal M)$. For each infinite
$A\subseteq\omega$ the reals splitting $A$ form a comeagre set in Cantor
space, so any nonmeagre family splits all infinite sets. This settles W, D
and C. E was checked above.

For T in both Miller and Laver use $2^{\aleph_1}=\mathfrak c=\aleph_2$.
Over GCH, all stages have the $\aleph_2$ chain condition
([Miller](../../lean/TopologyByExample/Forcing/ProperIteration/Iterands.lean),
[Laver](../../lean/TopologyByExample/Forcing/Laver/Iteration.lean)).
Inductively each stage has a dense presentation of size at most $\aleph_2$.
Names for trees on a countable set need at most $\aleph_1$ conditions each,
by using deciding antichains at the earlier stage. There are at most
$\aleph_2^{\aleph_1}=\aleph_2$ such names and the supports are countable.
The same count bounds the number of nice names for subsets of $\omega_1$.
Each coordinate adds a real, proving the equalities.

For R there is a direct argument. The [reaping principle gives
$\operatorname{cov}(\mathcal M)=\aleph_1$](../../content/theorems/miller-principles-meagre-covering.md).
Equivalently there is a small Lindelöf counterexample to R. One can also
take a set of $\aleph_1$ reals of positive outer measure.
[Rothberger sets of reals are null](../../content/theorems/rothberger-real-subset-lebesgue-null.md).
One can strengthen the scale counterexample to Z. [Repovš and Zdomskyy, Theorem 1.1](https://arxiv.org/pdf/1909.07614#page=2)
give two $\gamma$-subspaces of Cantor space whose product fails to be
Hurewicz. At least one must be uncountable, since countable spaces are
Hurewicz. Both are Rothberger. Indeed, partition a sequence of open covers
into infinitely many infinite blocks. In each block take all unions of
finitely many sets selected from distinct covers there. If one is the whole
space we are done. Otherwise these are open $\omega$-covers, since any
finite set can be covered using a different index for each point. The
$\gamma$ selection property recalled just after that theorem lets us pick
one such union per block so that together they cover the space. Keep the
corresponding choices and fill in unused indices arbitrarily.

#### What changing the arithmetic buys

In Models [1](../../lean/TopologyByExample/Forcing/Cohen/Profiles.lean#L47)
and [5a](../../lean/TopologyByExample/Forcing/CountablyClosed/Models.lean#L60)
use CH and diamond. The small cardinal characteristics and the Luzin set
follow from CH. Diamond gives the tree. Both T and E hold since
$2^{\aleph_1}>\mathfrak c$.

For the Cohen models 2, 3 and [5b](../../lean/TopologyByExample/Forcing/CountablyClosed/Models.lean#L162)
the first $\aleph_1$ Cohen reals form a Luzin set. A Borel meagre hull
depends on only countably many coordinates, and all the other Cohen reals
avoid it. The same support argument gives
$\operatorname{cov}(\mathcal M)>\aleph_1$ using a fresh coordinate outside
the supports of $\aleph_1$ codes. The ground Souslin tree survives, since
the product of Cohen forcing with the tree is ccc by the finite
$\Delta$-system argument. A cofinal branch in a splitting tree would also
give an uncountable antichain. The difference lies in T. In
[2 and 3](../../lean/TopologyByExample/Forcing/Cohen/Profiles.lean#L82)
the cube $2^{\omega_1}$ has size continuum. In 5b it is larger, and
[$2^{\aleph_1}>\mathfrak c$ gives T](../../content/theorems/not-two-pow-aleph-one-eq-c-compact-t2-card-at-most-c-implies-sequentially-compact.md).

In [6b](../../lean/TopologyByExample/Forcing/NSVTower/CentredModel.lean#L169)
and [7a](../../lean/TopologyByExample/Forcing/MartinAxiom/CentredModel.lean)
the $\sigma$-centred axiom with $\mathfrak c=\aleph_2$ gives W, C, R, M
and [T](../../content/theorems/ma-sigma-centred-compact-t2-card-at-most-c-implies-sequentially-compact.md)
as in the ground of the Souslin-tree extension. The tree refutes K and O.
[Model 7b](../../lean/TopologyByExample/Forcing/Examples/StemForcing/Model.lean#L7361)
keeps a tree and has $\mathfrak s=\mathfrak b=\aleph_2$, giving W and M.
Now $2^{\aleph_1}>\mathfrak c$ gives E and T, so C fails.

For R in 7b, any $\aleph_1$ meagre Borel codes occur by a bounded stage
by ccc and finite supports. Use a fresh block of $\omega$ stages beyond
it. Read one bit per stage, the parity of the first entry of the second
stem. The [stage conditions](../../lean/TopologyByExample/Forcing/Examples/StemForcing/Model.lean#L1763)
ensure both one-entry stems are available by surjectivity of the decoding,
having an entry is dense, and stronger conditions preserve that entry.
Given a condition on this block, pick a finite length beyond its support,
and decide the bits up to that length by strengthening in the corresponding
initial segment. Any finite continuation can now be prescribed on fresh
coordinates. Thus the bits form a Cohen real over the earlier model, avoiding
all the given meagre sets.

#### Why the large-continuum Martin’s axiom model loses T

In [Model 10](../../lean/TopologyByExample/Forcing/MartinAxiom/LargeContinuum.lean)
one still has the six consequences W, C, R, K, O and M of
$\mathrm{MA}(\aleph_1)$. This time the cube witnessing failure of T is
$2^{\omega_2}$. The general [bounds for T](../../content/theorems/continuum-size-sequences-tower-splitting.md)
are
$$
\mathfrak c<2^{\mathfrak t}\quad\Longrightarrow\quad\mathrm T
\quad\Longrightarrow\quad\mathfrak c<2^{\mathfrak s}.
$$
Here the second inequality fails. We need two features of this particular
construction to see why.

Put $\lambda=\aleph_{\omega+1}$. Over GCH, $\lambda=2^{\aleph_\omega}$,
so $\lambda^{\aleph_2}=\lambda$. The finite-support ccc iteration of length
$\lambda$ uses preorders on $\omega_1$. It has a dense set of size at most
$\lambda$, using finite functions with ordinal values. The bookkeeping hits
the [constant Cohen preorder](../../lean/TopologyByExample/Forcing/MartinAxiom/LargeContinuum.lean#L224)
at $\lambda$ many stages. Counting nice names for subsets of $\omega_2$
gives $2^{\aleph_2}=\mathfrak c=\lambda$.

In fact $\mathfrak s=\aleph_2$. The lower bound follows from W. For the
upper bound fix $\aleph_2$ of the Cohen coordinates. At each stage $\beta$
choose countable maximal antichains below stage $\beta$ deciding each
comparison in the actual iterand, including any default case. The union
of their supports has size at most $\aleph_1$. Give $\beta$ this set of
dependencies, empty at our constant Cohen stages.

A nice name for an infinite subset of $\omega$ starts with countably many
coordinates. Closing under dependencies in countably many steps gives a set
$B$ of at most $\aleph_1$ coordinates. The subiteration on $B$ embeds
completely. As in the trace argument, induct up the iteration. At a
retained stage the deciding antichains are already in the subiteration.
They remain maximal there by completeness at earlier stages, so the same
preorder on the same ordinals is interpreted in both extensions. Predensity
in that preorder is absolute. The omitted stages and finite-support limits
work as before.

Choose one of our Cohen coordinates outside $B$ and adjoin it to $B$. The
enlarged set is still closed under dependencies and its forcing is the
product of the old subiteration with this Cohen factor. No retained
comparison uses the extra coordinate. This Cohen real splits the interpreted
infinite set, and the splitting persists in the full extension. Hence the
chosen family suffices. The splitting family gives a sequence with no
convergent subsequence in the indicated cube, which has just continuum
many points.

### What has been checked

* The [ten assertions and simultaneous implications](../../lean/TopologyByExample/Theorems/TopologicalAlternatives.lean)
  are formalised in Lean. They include the three incompatibilities, the
  obstruction to ten disagreements, the exact tests for R and M, the
  seven positive conclusions from Martin’s axiom with continuum $\aleph_2$,
  the common six failures, and the eight failures from small $\mathfrak d$,
  a Luzin set, a Souslin tree and $2^{\aleph_1}=\mathfrak c$. The exact
  criteria for seven and nine failures are proved as well. For the seven
  successes the formal criterion retains O alongside K. The implication
  from K to O uses the external compact S-space theorem.
  The [ultrafilter criterion](../../lean/TopologyByExample/Theorems/CompactUltrafilterSelection.lean)
  and its proof from the tower number are formalised too.
* The forcing library supplies [simultaneous internal profiles for the four
  category models](../../lean/TopologyByExample/Forcing/Sacks/Model.lean),
  including [small splitting in A](../../lean/TopologyByExample/Forcing/FSRandom/Splitting.lean),
  and separately [the Martin’s axiom model](../../lean/TopologyByExample/Forcing/Cichon/FourModels.lean)
  and [the PFA model from a supercompact](../../lean/TopologyByExample/Forcing/ProperForcingAxiom/Model.lean).
* The first-order interpretations cover the [covering number](../../lean/TopologyByExample/Axioms/Independence/MeagreCovering.lean)
  and [uniformity number at $\aleph_1$ and the existence of a Luzin set](../../lean/TopologyByExample/Axioms/Independence/Cichon.lean). The [joint consistency certificates](../../lean/TopologyByExample/Axioms/Independence/TopologicalAlternatives.lean)
  give opposite answers to T under hypotheses with the same two powers,
  and the four possible combinations of R and M with the same six failures.
  The [bridge conventions](../../lean/TopologyByExample/Forcing/Certificates/Basic.lean)
  distinguish internal hypotheses from implications in the ambient theory.
* The full table is a mathematical synthesis. The Dow–Tall and Judah–Shelah
  forcing constructions, the extra preservation and trace arguments above,
  and the cited external implications are ordinary mathematical arguments.
  A check or dash in the table does not assert a Lean proof of a sentence
  about topology inside that model.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
