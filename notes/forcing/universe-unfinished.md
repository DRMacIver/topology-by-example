# Universe properties: unfinished Lean work

This is a historical inventory at the base of the branch. Some constructions
have since been integrated or replaced. Consult the [current handoff](topological-models/handoff.md)
and [matrix](topological-models/matrix.md) before restoring old files.

All 101 assignments to the thirteen exact [properties of a universe](universe-properties.md) are realised in
Lean. This note is about the fourteen further properties. It lists the constructions which were begun in Lean and
stop before a theorem about a row of the table, and those which are planned but not begun.

The unfinished files are not in the library. They are in the history of the repository, at commit `9d249e11a`
([pull request 1776](https://github.com/DRMacIver/topology-by-example/pull/1776)), in
`lean/TopologyByExample/Wip/`. To take up one of them, restore its directory with
`git checkout 9d249e11a -- lean/TopologyByExample/Wip/<directory>`, and then follow the changes of the library since.
At that commit each file builds without `sorry`, but **none of them settles a value, and no value in the tables
rests on them**. The arguments behind them are drafts in
[universe-principles](universe-principles/README.md). The letters are those of
[universe-properties.md](universe-properties.md). A *cell* is a pattern of cardinal characteristics as in
[universe-combinations.md](universe-combinations.md), and the letters after its number give the *row*: T or S says
that there is a Souslin tree or none, "power" that $2^{\aleph_1}>\mathfrak c$, Q that there is an uncountable
$Q$-set, and "plain" that neither holds.

The [random real construction](topological-models/research.md#random-reals-and-free-sets)
now gives L in cell 6, plain S and power S.
The [forest iteration](universe-principles/l-fails-lean-plan.md#8-the-forest-iteration)
now gives $¬L$ and $¬Hp$ together in the plain S and power S rows of cells 11 and 11P.
The Q S variants still need a preservation argument for the coding stages.

## Constructions begun in Lean

Names of directories are relative to `lean/TopologyByExample/Wip/` at that commit. Where the finished part of the same
construction is in the library, it is linked.

| Aim | Directory | Proved | Missing |
|---|---|---|---|
| L fails in cells 1 and 5, S rows | `PnAronszajn` | auxiliary results on chains | the two-step argument, that specialising a tree keeps (PN), the rows ([note](universe-principles/perfect-normality-pn-aronszajn.md)) |
| L fails in cells 11 and 11P, Q S rows | `CompactLSpaces` (finished parts: [`Forcing/CompactLSpaces`](../../lean/TopologyByExample/Forcing/CompactLSpaces) and [`Forcing/ForestSystems`](../../lean/TopologyByExample/Forcing/ForestSystems)) | the plain S and power S rows | that the coding stages for a $Q$-set keep the systems tight and, in 11P, keep the partition ([plan](universe-principles/l-fails-lean-plan.md)) |
| L fails, first in cell 7 Q S | `GenericLSpace` (finished part: [`Forcing/GenericLSpace`](../../lean/TopologyByExample/Forcing/GenericLSpace)) | the theory of catching with labels | a model which uses it |
| N in cells 9 and 4 Q, T rows | `MergingFamilies` | the poset and its one-step mathematics | the iterand with its guesses, and the rows: steps 7 and 8 of the [plan](universe-principles/n-souslin-lean-plan.md) |
| N in cells 8, 7 and 3 Q, S rows | `TowerCoding` | the poset for coding along the rows of a relation, and the guess | that coding keeps the guess, the iteration, the ground model, the rows ([notebook](universe-principles/notebooks/filter-laver.md)) |
| K in S rows | `CountableTightness` (finished part: [`Forcing/CountableTightness`](../../lean/TopologyByExample/Forcing/CountableTightness)) | the relevant code of a space, and local $\pi$-bases of countable size | the iterand with names of ultrafilters, coherent ultrafilters, the reflection described [below](#k-reflecting-a-counterexample), the rows ([plan](universe-principles/k-lean-plan.md)) |
| L in cell 5, power S | [FreeHechler](../../lean/TopologyByExample/Forcing/FreeHechler/Endpoint.lean) | The mixed iteration gives FB and the full plain S profile, including $\mathfrak s=\aleph_1$. | The power row has more names for thin relations than there are stages of the iteration. See [Theorem 1.6](universe-principles/perfect-normality-20.md). |
| A and B fail in cell 7 Q T | `LabelledCovering` | the labelled property implies the unlabelled one; it is kept by linked posets, by the poset for narrow sets, by Cohen stages with new branches, and at limits | the bookkeeping, the induction over the stages, the rows ([sections 3.1 to 3.3](universe-principles/property-B-8.md)); cell 8 Q T is done in the library |
| B fails in cells 5, 7 and 8, S rows | `PermutedTrees` | the properties of the sorted relations | that $\sigma$-centred posets are sorted, reflection along the iteration, the models ([plan](universe-principles/ml-b-lean-plan.md)) |
| B fails in cell 12, T rows | `FanCriterion` | the criterion, and the iteration (`exists_guide_extend`) | the run of the construction from $\diamondsuit$, an internal form of [`CapturingPrinciple`](../../lean/TopologyByExample/Theorems/FanGuessing/Principle.lean) in the last model, the rows ([notebook](universe-principles/notebooks/fan-criterion.md)); that A fails there is known |
| J in cells 9 and 4 Q | `OneSidedLabels` | the one-sided label trees up to fusion | properness, homogeneous labels, localization, that pairs are kept, the rows ([notebook](universe-principles/notebooks/step-rows.md), [sections 3.5a and 3.7](universe-principles/property-B-proof-side-10.md)) |
| I fails in cell 3 Q T | `GoodnessModels` (finished part: [`Forcing/GoodnessModels`](../../lean/TopologyByExample/Forcing/GoodnessModels)) | the book of ultrafilters for a given setup | the reading of names, a setup with right guesses, the last model with its $Q$-set and values ([plan](universe-principles/i-goodness-lean-plan.md)) |
| I fails in cells 2 and 2B | `SealingTrees` | the sealing poset and its fusion | boundedness from a dominating real, the property `Selects`, the iterand, an iteration of inaccessible length ([plan](universe-principles/i-fails-lean-plan.md)) |
| Tr in cell 6, T rows | `RandomAutomorphisms` (finished part: [`Forcing/RandomAutomorphisms`](../../lean/TopologyByExample/Forcing/RandomAutomorphisms)) | automorphisms of names, averages, a lifting on one coordinate | the names and supports in the model ($\aleph_3$ random reals over CH, then $\sigma$-linked posets), additivity, the exchange argument, the rows ([plan](universe-principles/tr-cell6-lean-plan.md)) |
| Tr in cell 10 | `MeasuredTrees` (finished part: [`Forcing/MeasuredTrees`](../../lean/TopologyByExample/Forcing/MeasuredTrees)) | the poset of trees with nearly fair measures | that a random point stays random, the rows ([plan](universe-principles/tr-cell10-lean-plan.md)) |
| Tr in cell 6B Q | `MeasuredEscape` | fusion for item 5 of the plan | the statement about escaping names, and items 1 to 4 and 6 to 8 ([plan](universe-principles/tr-cell6BQ-lean-plan.md)) |
| Tr in cell 4 | `TrivialInPowerRows` (finished part: [`Forcing/TrivialInPowerRows`](../../lean/TopologyByExample/Forcing/TrivialInPowerRows)) | kept systems of small sets | the one-step property for random and Silver forcing and for the posets of big families, the rows ([notebook](universe-principles/notebooks/trivial-power.md)) |
| Tr in cell 9 Q | `TrivialMillerQ` | blocks of random reals and the family of sets built from them | a coding poset which keeps points random, the assembly ([notebook](universe-principles/notebooks/trivial-miller-q.md), and [below](#trivial-automorphisms-with-a-q-set)) |
| $\mathfrak c=\aleph_2$ from the axiom for the proper posets which keep a Souslin tree | `ProperTreeAxiom` (finished part: [`Forcing/ProperTreeAxiom`](../../lean/TopologyByExample/Forcing/ProperTreeAxiom)) | a closed chain | fusion, properness, the bound on the continuum ([section 5 of the notebook](universe-principles/notebooks/pfa-tree.md)) |

**A and B in the rows without Souslin trees and $Q$-sets.** The
[joint iteration](../../lean/TopologyByExample/Forcing/JointFar/Iteration.lean) now supplies
free sequences for all splitting relations of being far in 26 profiles.
This gives SA, hence B using J. For A the missing step is sequentiality,
which is stronger than sequential compactness.

## Constructions without Lean files

The following are plans on paper. No part of them is proved in Lean unless this is said.

### K: reflecting a counterexample

Let $V_1$ be a stage of the iteration, $W$ the last model, and $X$ a compact regular space in $W$ which is not
left-separated and not pointed.

1. The relations between basic sets of $X$ (inside, disjoint, contained) are subsets of $\omega_1^2$, so they lie
   in a stage $V_1$ together with a point in each nonempty basic set. This gives `Traced V₁ W X R D T`, and the part
   of $X$ in $V_1$ is compact regular, not left-separated and not pointed.
2. List $\omega_2$ points of $X$ in $W$, closed under limits along the last ultrafilter and meeting all nonempty
   basic sets. Let $E$ be the first $\alpha$ of them, for $\alpha$ of cofinality $\omega_1$ such that the countable
   subsets of $\alpha$ in $V_1$ are bounded below $\alpha$. This gives `LimitsIn`, and `BoundedIn` follows from
   $\mathfrak b>\aleph_1$ by closing off at $\alpha$.
3. `exists_relevantCode` gives a relevant code, the iterand gives `SeparatedAt`, and `CodeOf.leftSeparatedIn`
   contradicts the choice of $X$.

No hypothesis on $2^{\aleph_1}$ is needed. The second clause of the principle, (B') in the
[plan](universe-principles/k-lean-plan.md), needs in addition the poset for a P-ideal, and nothing of this is begun.
Some compactness is needed in the statement about local $\pi$-bases. For countably compact regular spaces it fails:
under CH there are countably compact dense subgroups of $2^{\omega_1}$ which are hereditarily separable (Hajnal and
Juhász, recalled and not checked).

### Free sequences in cell 2B Q S

This would give A and, with J, also B. The other $Q$ rows with this principle are in
[`Forcing/SequentialModels`](../../lean/TopologyByExample/Forcing/SequentialModels). The tower stages are the even
stages which are not limits. At limit stages the poset of infinite sets modulo finite sets is used, at the stages
after limits the posets which add free sequences, and at the other odd stages the splitting posets or the poset for
small trees.

1. *Selectivity at $\lambda+2$.* The tower is the same as at $\lambda$ and the iterands at $\lambda$ and
   $\lambda+1$ are totally proper, so there are no new sequences of reals. Hence `HasCountableBase` or `Decides`
   passes from the stage $\lambda$ to the stage $\lambda+2$.
2. Restate the lemmas on `UsesSteps` (`stage`, `cofinally`, `capturesTower`, `sparseAgreementIn_of_tower`,
   `borelIn_of_tower`) with the hypothesis that `SelectiveAt` holds at all stages of the set of tower stages. They
   use `SpacedBy` only through `selectiveAt`. `LocalizesBelow` must admit iterands which localize for all bounds.
3. The same for the assembly of the model, with bookkeeping shifted by two stages.

### Failure of A in cells 6B and 2B with a Q-set

The system of neighbourhoods on $\omega_1$ which refutes A must survive Laver forcing, or Mathias forcing for the
coideal of a tower. The proposal is to strengthen the property which is preserved from points to measures. The
steps have not been checked by a second reader.

1. A measure is a finite nonempty set $F\subseteq\omega_1\times\omega$, giving a set $P$ of points the mass
   $|\{z\in F:z_1\in P\}|/|F|$. The system is *measured* if every unbounded family of measures has all late points
   as limits. This implies the hitting property `IsHitIn k` for all finite $k$.
2. Limit stages are as in [`Forcing/HitSystems`](../../lean/TopologyByExample/Forcing/HitSystems), with
   approximate versions of "near" and "missing".
3. *Cluster lemma.* For every sequence $(f_n)$ of measures and $\varepsilon>0$ there is a measure $F$ such that for
   every countable $c$ there are infinitely many $n$ with $F(c)\le f_n(c)+\varepsilon$. Take the supremum of the
   masses of finite submeasures $F$ for which $\{n:F\le f_n+\delta\text{ on the subsets of }c\}$ is infinite for all
   $c$ and $\delta$. If it is less than 1, apply the measured property to the restrictions of the $f_n$ to the
   complement of $c$, and add a late point to $F$.
4. *Laver forcing.* Use pure limits at depth $l$ with error $1/(N+l)$. The difference of consecutive errors pays
   for the cluster lemma.
5. *Measured creatures.* Call $H$ good for $(l,\theta)$ if for each $c$ with $H(c)\ge1-1/\theta$ some step at $l$ has a
   level all of whose nodes put a member of mass at least $1-\varepsilon$ in $c$. Averages are good by
   [`exists_thin_tree`](../../lean/TopologyByExample/Forcing/MeasuredQSet/Tree.lean).
6. The poset for small trees is totally proper and keeps `IsHitIn k` for all $k$. An unbounded family then has a
   countable unbounded subfamily, by pressing down, and this is in the ground model.
7. In 6B Q use the poset for small trees in place of forcing with a given tree, which is not known to keep the
   system. In 2B Q the step for Mathias forcing is still to be found.

### Failure of B in cell 7 with a Q-set

For the narrow sets of [sections 3.1 to 3.3](universe-principles/property-B-8.md) a stationary form of the covering
property is useful. For a model $N$ over the ground model $M$, let SC$_M(N)$ say: for every stationary
$S\subseteq\omega_1$ in $N$ and every $r:S\to\mathcal P(\omega)\cap M$ in $N$ there are $\delta\in S$ and a finite set
$F$ such that for every $n$ the set $F$ works for $\{\gamma\in S:r(\gamma)\cap n=r(\delta)\cap n\}$. The values of $r$
must be reals of the ground model, since the statement is false for arbitrary reals. It is also false if one $F$ is to
serve all stationary subsets of $S$. The row in cell 7 needs finitely many traces at once.

### Nontrivial automorphisms by towers

The iterations of [`Forcing/FilledTowers`](../../lean/TopologyByExample/Forcing/FilledTowers) use tower posets at the
stages which are not successors and arbitrary posets of a given kind at the others. For a further row choose this
kind by a formula in `exists_book`, prove what the row needs, and take the automorphism from
`nontrivialAutomorphismIn`. The failure of Tr is still only on paper in the T rows of cell 3 without a $Q$-set
(towers with ultrafilter posets, [section 4.5](universe-principles/axioms-6.md)) and in those of cell 5 (towers and
Hechler reals, [axioms-7](universe-principles/axioms-7.md)).

### Trivial automorphisms with a Q-set

*By towers, for cell 8.* There is an iteration which has, for each lifted automorphism which is not induced, a closed
stage whose iterand is the poset of its tower (`IsTowerBook.exists_tower_stage`), and unfilled towers stay unfilled in
it (`splitsStages`). These two steps were proved in Lean and then removed from the library, since the argument was not
finished. The files are in the history of the repository, at commit `b44d3cecc`, in the directories `TowerBook` and
`Splitting` of `lean/TopologyByExample/OpenProblems/Resolved/AutomorphismModels`. It remains to do the following.

1. The cardinal characteristics, the chain condition, the size of the continuum and the $Q$-set for this
   bookkeeping. The library lemmas on `Book` use only `Returns`, which `exists_nice_towerBook` provides, but the
   preservation theorems assume `Nice` at every stage, and the tower stages are not of this kind. There one has to
   show that the escaping sequence is kept, by the argument of `CodedRun.unfilled`, and the Souslin tree of the
   ground model.
2. That the generic set refutes the automorphism. `exists_wrong` uses `Reflecting` only through membership and
   closure of the submodels under $F$, so a weaker hypothesis suffices, which `StageRun.closed` provides. Let
   $(B_\xi,X_\xi\cap B_\xi)$ be the tower and $W[H]$ the extension. No set $Z$ in $W[H]$ satisfies
   $Z\cap F(B_\xi)=^*F(X_\xi\cap B_\xi)$ for all $\xi$. The functions
   $\{(n,2n+\chi_{F(X_\xi\cap B_\xi)}(n)):n\in F(B_\xi)\}$ form a tower which is unfilled in $W[H]$, so also in the
   last model, but the image of the generic set under $F$ would fill it.
3. The [diamond principle](../../lean/TopologyByExample/Forcing/Constructible/DiamondStat/Model.lean) for stationary
   systems in the model with $\aleph_1$ Cohen reals added, which the row with a Souslin tree needs.

A stage which uses the poset of the tower $(B_\xi,X_\xi\cap B_\xi)$ adds a filler for a tower which had none. The
functions $\{(n,2n+\chi_{X_\xi}(n)):n\in B_\xi\}$ have no one-to-one filler before this stage, and the generic set gives
one. So preservation can only be asked for towers which appear before, or at a stage with a linked iterand.

*By random points, for cells 9 and 4.* The coding poset of the $Q$-set must keep points random over the earlier
stages. The posets in the library do not serve. The one-sided coding makes $\operatorname{non}(\mathcal M)=\aleph_1$,
and the creature posets separate both a set and its complement. The proposal is to use the one-sided label trees
of `OneSidedLabels` with sets of rates of growth.

* At place $m$ a test is a finite set $a$ of numbers below $P(m)$ with $|a|\le P(m)^{1/2-1/(c+3)}$ for the rate
  $c$, and it is bad if it meets the set $K^\delta_m$, where $|K^\delta_m|\le2^m$. The points of the tower satisfy
  $x_l(m)\in K^\delta_m$ for $l\ge\delta$ and almost all $m$.
* One notion of smallness does not suffice for the iteration, but a set of rates does, as in
  [`Forcing/SuppliedRates`](../../lean/TopologyByExample/Forcing/SuppliedRates).
* A single lemma should cover Silver forcing, Miller forcing, the tree posets, the posets with finite norms and
  the label trees: a proper poset which localizes for all widths $P^{1/e}$ has the one-step property.
* For random forcing the values of measure at least $4^{-m}$ form slaloms of a larger rate, and the others cost at
  most $|K_m|/4^m$.

*Intervals, for cells 7 and 3.* The poset which avoids a relation does not keep the rows on intervals for arbitrary
codes. If all reals of the ground model are coded, the generic set makes the complement of the eventually zero
sequences relatively $F_\sigma$, so the reals of the ground model become bounded. A possible repair is to add
$\aleph_1$ Cohen reals $c_\alpha$ first and to keep the statement that, for countable $N$ and
$\delta=N\cap\omega_1$, the real $c_\delta$ is not dominated by $g(y)$ for any $g$ coded in $N$ and any finite
sequence $y$ of coded reals. This needs a limit theorem with $y$ as a further parameter.

### Uniformising ladders with a Souslin tree

The [preservation proof](../../lean/TopologyByExample/Forcing/LadderRows/Souslin.lean)
now gives UL and a countably compact dense system in both tree variants
and both powers of fourteen cells, including
[cell 9](../../lean/TopologyByExample/Forcing/MixedRows/Splitting.lean).
The [iteration without new reals](../../lean/TopologyByExample/Forcing/LadderRows/CH.lean)
also gives both principles with CH and a Souslin tree. The capture
profiles require separate arguments.

This file was written by Claude (Anthropic's AI model) and updated by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
The forest update was written by Codex (OpenAI's AI model) under the direction of
Vinicius de Oliveira Rodrigues.
