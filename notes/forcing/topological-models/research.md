# Further properties over the 101 profiles

See the [handoff](handoff.md) for the current counts, proof interfaces and
remaining constructions. The notes below follow the investigation in order.

The starting point is the table of [profiles](../universe-combinations.yaml) at
`a0bf2c0975`. The initial count reported 746
settled questions out of 1,414. Each question asks what one exact profile
says about **one** further property. A positive and a negative answer in
different extensions of the same ground, with the same exact profile, suffice
for independence. A deduction from a special feature of a construction
does not suffice for implication. A model of a conjunction needs a single
witness to that conjunction.

The completion criterion for each entry is a compiled Lean proof of the
full implication (possibly of the negated property), or compiled proofs
of both model constructions with the same thirteen values. The checker
must retain the joint hypotheses and distinguish any large-cardinal
assumption. A single model, a consistent propositional assignment or a
draft argument leaves the question unresolved. The wider satisfiability
question asks for a single witness or an exclusion of each assignment.

## First constructions to check

* **Free sequences.** The statement of `Joint.exists_stagePoset` supplies a
  poset in each CH model. A name for an arbitrary such order should suffice,
  without a new definition of its conditions at every stage. The test is to
  discharge `hasJointIterands_of_frees`. The reflection, last collapse and
  choices of companion iterands are already theorems in `FarRelationRows`.
  The conclusion FP gives SA, and SA together with J gives B. A further
  principle is needed for A.
* **Uniformisation.** Test whether one preservation argument for the
  [ladder iterand](parcels/ladders.md) suffices for the rows with a Souslin tree.
* **Free or bounded.** Test the [Hechler argument](parcels/hechler.md)
  against the current iteration library.
* **Simultaneous values.** [Audit](parcels/audit.md) the correspondence
  between model statements and what can be read from them.
* **Separation.** Try the [small support argument](parcels/support-separation.md)
  for models with random reals and no Souslin tree.
  Check [agreement of generic filters](parcels/separation.md) for other iterations.
* **Closed partitions.** [Compare](parcels/partition.md) the topology of the interval
  with the set-theoretic coding by trees.

## Reaping

For a splitting family with supports, each infinite subset of the
naturals is split outside a countable set of indices. A family of size
less than the continuum therefore has a common splitter. The union of
the exceptional sets has size at most the maximum of the size of that
family and $\aleph_0$, even for a singular continuum. Thus
$\mathfrak r=\mathfrak c$. In the absence of CH this rules out Miller
reaping. The same equality follows from either
$\mathfrak b=\mathfrak c$ or $\operatorname{cov}(\mathcal N)=\mathfrak c$.

This is why `NoMillerPrinciplesIn` alone need not include a reaping
conclusion. Its three fields give failure of grouping, approximation
and small hitting. The extra reaping conclusion can be inferred for
particular models using these rules when the hypotheses hold there.

## Free sets and Hechler reals

The plain profile of cell 5 with no Souslin tree now has a
[free-or-bounded model](../../../lean/TopologyByExample/Forcing/FreeHechler/Endpoint.lean).
If a thin tree were Souslin, an uncountable free set would be an
antichain, and an uncountable bounded set would be a chain, since every
pair of its points has a common strict upper bound. Thus separate
tree-destroying stages are unnecessary.

The central abstraction is
[`Book.Coupling`](../../../lean/TopologyByExample/Forcing/HechlerSplitting/Coupling.lean).
The caller describes how to extend two filters together by one stage
and which restrictions the conditions must satisfy. The limit argument
applies both to the original coded Hechler forcings and to iterations
mixing free sets and Hechler reals. Presentations of the individual
orders suffice for the splitting and Q-set arguments. The enumeration
of all thin relations still uses cardinal arithmetic in the ground.

The same proof now works with a small bounding number in cell 7. The
second iterand adds a sequence avoiding narrow sets. For both choices
of iterand, the argument at limits uses a
[`PresentationFamily`](../../../lean/TopologyByExample/Forcing/FreeHechler/Family.lean).
It specifies how to recognise the presentations, find incompatible
conditions, read stems in the ground and project a pair of orders
through an elementary map. Families can be combined by tagging
their codes. A tag is needed because the definition of the order may
itself depend on the generic filter. The tag determines which
projection to apply on both sides of the elementary map.

[`exists_free_mixed`](../../../lean/TopologyByExample/Forcing/FreeHechler/Mixed.lean)
provides the iteration and lists the default stages cofinally often.
The arguments for the bounding and category invariants remain specific
to [Hechler forcing](../../../lean/TopologyByExample/Forcing/FreeHechler/Iteration.lean)
and [narrow sets](../../../lean/TopologyByExample/Forcing/FreeNarrow/Iteration.lean).
Both use the same argument for the remaining profile, for separation
and for unpredictability.

## Separation

Two different constructions use the same observation. Suppose a
normalising function has the same values below $δ$ in two extensions.
Suppose also that the two test sets agree below $δ$ and differ at
$γ≥δ$. Each $β<δ$ lies opposite $γ$ in one extension. By monotonicity
the larger of the two function values at $γ$ separates $γ$ from all
the earlier points. The argument is in
[Prediction](../../../lean/TopologyByExample/Forcing/CoherentNormality/Prediction.lean).

* In the mixed Hechler iteration, prescribe a condition on the left
  forcing failure at a particular $γ$. Couple the two generics to
  agree on the initial stage containing the relation and on a
  countable elementary submodel with trace $δ$. The bits used for the
  test differ at $γ$, contradicting that failure.
* For random forcing one may flip any of uncountably many independent
  bits. The relation uses at most $ℵ_1$ coordinates. Choose the test
  bits outside these supports. Each value of the normalising function
  has a witness with countable support. At a closure point $δ$ of the
  bounds on these supports, changing bit $γ≥δ$ preserves every earlier
  value. This gives separation and failure of the prediction principle
  together in [sixteen models](../../../lean/TopologyByExample/Forcing/OmegaOneRandom/Separation.lean).

### Removing the last Souslin tree

A finite support iteration can arrange an axiom for orders with
countable traces preserving a fixed coherent Souslin tree. Adding a
branch then gives a model with no Souslin tree. This is the same
[final step](../../../lean/TopologyByExample/Forcing/TreeNormality/Traces.lean)
in cells 3, 5, 7 and 8 with $2^{ℵ_1}=𝔠$ and no uncountable Q-set.
It gives separation, unpredictability and missed Borel guesses
together. In 5 and 7 we also keep a large tower family.

Two details make the iteration easier to vary. At an unsuccessful
guess it is enough to use any σ-centred order. The trivial order
works. For preservation of an unbounded family in cell 3 we may
alternate orders with countable traces and Canjar forcing. At each
stage only the order actually chosen needs a preservation proof.
The [common criterion](../../../lean/TopologyByExample/Forcing/CanjarIteration/TracePreservation.lean)
takes the unbounded family as a parameter.

For [large power](parcels/power-separation.md) there is a difficulty
with moving the generic when the parameter of a tree changes. Here is
a test for proposed proofs, still informal. At limit levels construct
a splitting tree by choosing one of two disjoint countable sets of
branches, both covering the earlier nodes and sealing any guessed
maximal antichain. Choose the alternative at δ by the bit to be
flipped. A generic antichain can have already met every branch of
the other alternative below δ. In the usual fusion construction one
can hit these branches one at a time after they have diverged from
the finitely many protected branches of the chosen level. Thus an
antichain agreeing below δ in the changed tree may have no further
nodes available. Producing two fresh generics that agree below δ
does not by itself preserve a stationary set of failures defined
from the original generic. This leaves the separation question at
large power open by this method.

## Random reals and free sets

In a model of Martin's axiom at $ℵ_1$, add more than $ℵ_1$ random
reals. For a name for a relation on $ω_1$, call a finite sequence
acceptable if for each term some condition of relative measure
greater than one half forces that no smaller term is related to it.
The condition may depend on the term. If the order of acceptable
sequences is ccc, Martin's axiom gives an unbounded family and hence
an uncountable free set. Otherwise thinning produces a reindexing
with a uniform positive lower bound on the probability of a pair
being related. Sample the limiting law along a uniform ultrafilter
to get an uncountable set in which each finite subset has a strict
bound. The two alternatives are also useful for ruling out a Souslin
tree in a measure extension.

The [sampling interface](../../../lean/TopologyByExample/Forcing/RandomSampling/Context.lean)
requires a condition and a family of events to stay readable on a
small support. The events used to test the law need not be the ones
being sampled. This distinction allows the reindexing. The
[application](../../../lean/TopologyByExample/Forcing/HereditaryRandom/Principle.lean)
needs only a ccc representation with enough independent thresholds.
For random forcing a support for $ℵ_1$ antichains leaves fresh
coordinates. The argument does not cover a forcing with only $ℵ_1$
coordinates. The resulting free or bounded principle gives L for
cell 6 without a Souslin tree or Q-set at both powers. It also holds
simultaneously with random readings in a model with $𝔠=ℵ_3$.

## Covered nodes with a Q-set

In [the covered nodes iteration](../../../lean/TopologyByExample/Forcing/UniverseSpectrum/Joint/Canjar.lean)
one can choose the free stages. An unsplit real gives large splitting,
and a narrow set gives small splitting. The same bookkeeping handles
the linked posets and Souslin orders. A countable collection of traces
provides readers for both the escape property and the labelled unbounded
family. In cell 7 with a Q-set and no Souslin tree this supplies the
negative side of L. The free or bounded construction gives the other side.

## Mixing tree and ladder stages

We want CH, Souslin's hypothesis and uniformisation of one ladder
system on a stationary costationary set $E$. Use a countable
support iteration with both the tree order and the ladder order
cofinally often. To keep CH, the problem is to add no new reals.
The induction for the tree order gives two different obligations.

* To restore genericity over a tower of auxiliary models, each
  stage must be proper over a coherent countable chain. After
  lifting the models through a prefix of the iteration, choose a
  name for a stronger condition generic over the lifted chain.
  The proof of [this naming lemma](../../../lean/TopologyByExample/Forcing/NoNewReals/ChainMaster.lean)
  only uses the carrier and order of the iterand. The ladder
  proof uses finite prescriptions for the values on a ladder at
  the limiting height. The prescription below any earlier height
  is finite. This is also enough to handle a chain which lacks
  a greatest member.
* To extend a generic filter on the first model $K$ across one
  coordinate, the **same** extension of the filter must work for
  every suitable lower bound. We can pick $K$ with height outside
  $E$ and put extra parameters in it. The auxiliary models do
  not have to have this property. Thus we can use the original
  tree argument at the tree coordinates. At a ladder coordinate,
  build a descending sequence of conditions in $K$ whose prefixes
  lie in the old filter. For any given dense set in $K$, density
  of the projected extensions provides the next term. Take the
  upward closure of their projections to the successor stage.
  Given a lower bound of the old filter, extend it with the name
  for the union of the entries of the sequence. In every generic
  extension containing that bound the entries form a directed
  family. Decisions in $K$ make the required bounds cofinal at
  its height, and no ladder at that height has to be guessed.
  This gives a condition extending all the entries.

[Both cases](../../../lean/TopologyByExample/Forcing/LadderRows/CH.lean)
compile. The two checked joint profiles contain UL and CD. The one
with Souslin's hypothesis gives the missing negative witnesses for
F and Hp under CH. Positive witnesses in this profile are still needed.

## Pointed families

In a perfectly normal countably compact noncompact space there is
[a sequence and an increasing open cover](../../../lean/TopologyByExample/Theorems/SequentialFamilies/SeparableCover.lean)
of its closure of length $\omega_1$ with no single member covering it.
Use the points of the closure and the closed complements of these open
sets for a [pointed family](../../../lean/TopologyByExample/Forcing/MergingFamilies/Principle.lean).
An infinite set of indices almost contained in each of the prescribed
neighbourhoods has a cluster point outside the cover. Thus the principle
PD asserting that all such families can be filled suffices for N.

The list of closed sets has length $\omega_1$ but the collection of
points need not. Reflect the latter by its trace at a stage closed
under the witnesses needed by the defining conditions. Guess the
list and the trace at a limit stage and force with the merging trees.
This uses the usual iteration with splitting or unsplitting reals on
a cofinal set of successor stages. The
[four resulting models](../../../lean/TopologyByExample/Forcing/MergingFamilies/Models.lean)
give PD together with C2, LB and $\neg$MR in the Q-set variants of
cells 4 and 9 with either value of Souslin's hypothesis. With a
Souslin tree, these give the other side of two independence proofs.

The same trace and guessing argument now also supplies the two
filter Laver constructions. The iteration interface can use a
name depending on earlier parameters without having to define a
uniform choice function for them. This is useful when a collection
of reals is itself the parameter for the order at a stage.

## Countable tightness and NSV towers

The [necessity argument](../../../lean/TopologyByExample/Theorems/OpenColouring/Necessity.lean)
proves $¬$NT $⇒$ J, and the equivalence under Martin's axiom for $ℵ_1$
dense sets. Given an uncountable family of conditions, take a Δ-system
of the finite sets of club gaps. It suffices to fix the first coordinates
in the root. An intersection with an interval of the opposite colour
would then occur inside one condition. Thus the two families of
ordinal intervals give separated sets in the tower space. Choose
disjoint open neighbourhoods by complete normality. By compactness,
each condition contributes only finitely many integers outside the
corresponding neighbourhood on either side. Two conditions recording
the same two finite sets are compatible. This proves the chain
condition without an enumeration of individual triples or of their
initial segments.

## Preserving one coherent tree

In the marking order, separate the properties needed to build
masters from those needed to destroy a particular tree. For the
former, the labels need only be Souslin trees in the ground
model. Work with finite tuples of old nodes throughout. When
pruning a promise, reflect a missing refinement by taking a
countable model containing an old countable model as an element.
The cut of the tuple at a prescribed earlier level lies in the
old model and hence in the larger one. To
[destroy a given tree](../../../lean/TopologyByExample/Forcing/Capture/Mixed/Marks/Destruction.lean)
it suffices that it stay branchless. At each level the nodes
that cannot be avoided lie in a single finite tuple. If the
resulting finite levels were unbounded, pruning would give a
cofinal branch.

The [reduction for a coherent tree](../../../lean/TopologyByExample/Forcing/CoherentTree/Decisions/Reduction.lean)
starts with a Souslin tree in some branch extension. Minimal
decisions about an index tree give an order in the ground
model. Its antichains are countable by bounding their projections
in the extensions. Coherence precludes uncountable chains in any
of these extensions. Split uncountable subsets of the order into
successors and incomparable elements, discarding countably many
points at a time. The binary tree of decisions that retain
uncountably many points is Souslin. A cofinal branch would
produce an uncountable chain of splitters. Thus the ground
model already has a tree which stays branchless in every branch
extension. This avoids having to represent the levels of a
name by decisions at exactly the same height.

For iteration the extra condition on a stage can be expressed by
[common names](../../../lean/TopologyByExample/Forcing/NoNewReals/UniformStage.lean).
Fix the generic trace on a countable model. Choose names for conditions
meeting its dense sets in one realisation, including the prescribed
starting entry. The names must have a lower bound in every suitable
realisation. The order test between the names is absolute. The
successor step can then be shared by both orders. For the
[guided order](../../../lean/TopologyByExample/Forcing/Capture/Mixed/Pictures/Iteration.lean),
use its existing reservation argument in the reference extension
and its product masters on the auxiliary models. This proves that
the iteration adds no countable subsets of old sets. The names for
the top conditions need not be constant. A
[formula recipe](../../../lean/TopologyByExample/Forcing/Capture/Mixed/Canonical/Instance.lean)
for an order with a fixed ground parameter now gives both an
iteration and its table of top names.

With only these stages we obtain
[CH with no Souslin tree](../../../lean/TopologyByExample/Forcing/ProtectedTree/Models.lean).
First use the iteration to preserve CH and the coherent tree. Force
with this tree to eliminate the last candidate for a Souslin tree.
The branch gives separation and unpredictability, hence F and Hp.

To change the cardinal characteristics, divide the even stages between
two orders (possibly identical), each with the isomorphism condition
and preserving Souslin trees. Compute the values for
[arbitrary totally proper odd stages](../../../lean/TopologyByExample/Forcing/MixedRows/Construction.lean).
This calculation only needs CH in the proper initial segments and the
usual chain condition on the whole iteration. For each of fourteen
choices, it now suffices to compute the values once. They apply to
both [ladders](../../../lean/TopologyByExample/Forcing/LadderRows/General.lean)
and [protected markings](../../../lean/TopologyByExample/Forcing/MixedRows/Protected.lean).
The two choices using promises also record the stronger avoidance
property, so their negative partition values survive forcing with the
tree. In the branch extension the power of the first uncountable
ordinal is still large. Collapse it when needed. The collapse adds
no sequences of length $ω_1$, so both principles persist.

## Permutations and category

Two successive permutations can encode a Cohen real over the initial
segment containing the first permutation. The proof uses the finite
exchanges available to the second one. It works whenever the relevant
pair occurs, even if other forcing intervenes between pairs. An
$ℵ_1$-sized family of closed nowhere dense sets occurs in some initial
segment. A later pair gives a real outside the union. This
[category calculation](../../../lean/TopologyByExample/Forcing/TowerAutomorphisms/Category.lean)
allows Canjar stages in the gaps. They preserve an unbounded family
with labels while making the splitting number large. Keeping a
Souslin tree and either value of the power parameter gives two
models with a nontrivial automorphism.

## Compact points alongside Q-sets

Reserve five stages for each compact point requirement. Restrict all
other tasks to the remaining stages. Cofinal repetition lets each name
wait for such a stage. The same
[schedule](../../../lean/TopologyByExample/Forcing/CompactPoints/Schedule.lean)
works with the two splitting alternatives, the measured order, the
coding order and both partition alternatives. Each extension has FP and
SQ. FP gives SA, which together with SQ gives A. The last three
extensions have US too, so they also satisfy J and B.

For the Borel tower one task depends on its immediate predecessor.
Assign each task to a free even stage with a free odd stage immediately
before it. Shifting the odd bookkeeping by five provides these pairs
cofinally. The tower construction only uses the parameter of the task
and the preceding stage. Its proof therefore works on a partial schedule,
and the old alternating construction is a special case. This gives FP
and SQ again. In particular, none of the seven applications presupposes
that the orders at reserved stages preserve a specified Souslin tree.

## Two choices of free sets

The models for 1S and 3S can use the same coherent Souslin tree. Start
with a system of nodes and the tree. The cardinal calculation uses Canjar
stages interleaved with free set stages. To make the bounding number
large, include Hechler stages. To keep it small, preserve a scale.
The same preservation theorem works by
[giving all questions one label](../../../lean/TopologyByExample/Forcing/CanjarQSet/TrivialLabels.lean).

There are [two versions](../../../lean/TopologyByExample/Forcing/PersistentTrees/Model.lean)
of the iteration. If the free set stages only handle tree orders that
remain Aronszajn after adding the branch, the lifted iteration preserves
the node system. Reading the branch last shows that every candidate
Souslin tree has acquired an uncountable antichain. This gives covered
nodes and hence $¬L$.

For $L$, allow increasing relations on $ω_1$ whose bounded subsets
remain countable after adding the branch. A putative counterexample to
the free or bounded principle gives such an order by
[reading its name](../../../lean/TopologyByExample/Forcing/CoherentTree/Persistent.lean).
Each rank has a decision on the cone below a condition forcing failure.
An uncountable free set on those decisions would give an uncountable
free set in some branch extension by the chain condition. Thus the
second version gives the free or bounded principle. The two choices
of test give the two signs in distinct models of the same profile.

## Filling posets at a larger continuum

The order test in the coherent Souslin tree construction had two parts.
First check for a ccc preorder on $ω_1$ with greatest element zero.
Then check the chain condition for its product with the fixed tree.
The [common construction](../../../lean/TopologyByExample/Forcing/Tall/Test.lean)
accepts an arbitrary first-order test in the second part. A rejected
proposal gives the full relation. To use this construction, give the
formula with the order, the width and a ground parameter as arguments.
For preservation show that the full relation also works. For the filter
axiom show that the test reflects to earlier stages and that pulling
an order back along a surjection preserves the required property.

In the [filling application](../../../lean/TopologyByExample/Forcing/Tall/Filling.lean)
the parameter is a family of functions $f_ξ$ for $ξ<ω_1$. For every
unbounded set of indices and every $k$, some $n>k$ has all the values
below $n$ represented at $n$. Regard each function as its graph,
restricted to pairs $(n,v)$ with $v<n$. The condition is equivalent to
the following one for every $k$. A subset of $ω×ω$ meeting each column
$\{n\}×n$ for $n>k$ meets all the graphs from some index on. In one
direction the missed graphs give a counterexample. In the other, take
all the missing values in each column.

To pass to forcing, suppose a name meets every required column but
unboundedly many indices admit a condition below which its graph cannot
be hit. The filling condition on the order gives a column and one such
condition for each value in the column, all with a common refinement.
Extend it to decide a hit in that column. The condition for that
value gives a contradiction. This is precisely the hypothesis of the
[finite support preservation theorem](../../../lean/TopologyByExample/Forcing/Iteration/FiniteSupport/Kept.lean).
The [result](../../../lean/TopologyByExample/Forcing/MixedIteration/Preserve.lean)
works at every length and width.

In the iteration of length $ω_3$ the filling orders include both the
σ-centred orders and the orders of Souslin trees. A recurrent family
witnesses the failure of Martin's axiom at $ℵ_1$. The
[same support calculation](../../../lean/TopologyByExample/Forcing/UniverseSpectrum/Joint/TallStage.lean)
now serves the Martin, σ-centred, coherent tree and filling iterations.
In particular the [last model](../../../lean/TopologyByExample/Forcing/UniverseSpectrum/Joint/TallFilling.lean)
has $𝔰≤ℵ_2<𝔠$, splitting columns, and the filling axiom. It gives
$V,¬T,¬I$ together in tS. The smaller model with covered nodes gives
$¬V,T$ there. The two models leave the positive sign of $I$ unanswered.

## Changing the ground of a random extension

For the positive V witnesses we want one calculation that uses the
ground model's particular combinatorics and another that needs
$2^{ℵ_2}=ℵ_3$. Start with $W$ satisfying $𝔠=ℵ_2$ and arrange the
second equality by a closed collapse to obtain $W'$. A random condition
has a countable support and a countable code, so the two grounds compute
the same random order on the chosen index set. Choose a single filter
$G$ over $W'$ giving the required readings. Now $W[G]$ sits inside
$W'[G]$, with no new $ω_1$-sequences of old objects. This leaves the
invariant calculations and absence of Souslin trees intact.

The interface in `SuccessorRandom.Readings` returns both the generic and
the comparison of the extensions. For 6BS the original calculation
starts from a Laver model. For 11S and 11PS we use grounds with small
dominating number and opposite values of the partition principle.

## Freeing point families after a finite delay

A point family reflects to a stage of uncountable cofinality. To use it
several steps later it suffices that the intervening orders add no
countable sequences of old objects. The
[delay lemma](../../../lean/TopologyByExample/Forcing/FreePoints/Delay.lean)
proves this once by induction. It applies both to the original delay of
three steps and to the free slot two steps after each limit in the
[compact point schedule](../../../lean/TopologyByExample/Forcing/CompactPoints/FreeThirds.lean).
Thus the compact point and free sequence constructions for 3, 4, 7,
11, 11P and 12 in the small-power case without trees give free sets of
points in the same model. In particular A, B and N hold there together.

For 9S, Miller stages make the dominating number large and fat trees
make old reals meagre. Both orders preserve the localisation and
interval tests giving the small invariants. The same schedule gives all
three conclusions. With larger power, the simpler iteration freeing
point families gives N in 9XS. The proof there does not give A or B.

## Trivial automorphisms with small category covering

Use Miller and Silver forcing together with a third order that catches
names. Miller stages give large dominating number. Silver and the third
order supply the two stationary sets of stages for the automorphism
argument. To keep category covering small it suffices to preserve
randomness of a suitable ground point over each countable submodel.
The [common argument](../../../lean/TopologyByExample/Forcing/AutomorphismModels/Silver/MillerMix.lean)
separates this requirement from the uniformity calculation.

* In 9 the third order adds a random real, making the old reals meagre.
  Preserving interval tests controls the bounding and splitting numbers.
* In 10 the third order uses nearly fair measures on binary trees.
  Its [fusion](../../../lean/TopologyByExample/Forcing/MeasuredTrees/PointFusion.lean)
  keeps a positive section at a random point while meeting the required
  dense sets. It preserves rows, so uniformity remains small.

The proof that the generic branch catches names uses the closure of
the family of splitting trees under cones. This
[branch argument](../../../lean/TopologyByExample/Forcing/SplittingTrees/Branch.lean)
also applies to the original splitting order.

## Refining splitting after a branch

For 1S and 5S keep a coherent Souslin tree through the iteration and force
with it at the end. The colour orders needed to rule out a Souslin
tree after the branch admit sorting witnesses and have ccc product
with the preserved tree. The
[filter argument](../../../lean/TopologyByExample/Forcing/Sorted/Filters.lean)
accepts the extra product requirement, while the calculation of
refined splitting uses only the individual stages. For 1S the extra
Laver–Prikry stages need the [recovery argument](branch-limits.md)
after moving the branch to the beginning. The resulting models
have RS and hence refute B. A different construction with free
sequences witnesses B in each of the two profiles.

## One schedule for 6BQ and 9Q

Both models have an uncountable $Q$-set with $\mathfrak s=\operatorname{cov}(\mathcal M)=\aleph_1$
and $\mathfrak d=\operatorname{non}(\mathcal M)=\mathfrak c=\aleph_2$.
On the stages available between splitting tasks the
[two choices](../../../lean/TopologyByExample/Forcing/MeasuredModel/Slots/Result.lean)
are Laver forcing for 6BQ and Miller forcing for 9Q.

Choose the family of functions for the splitting tasks under CH.
[Digits](../../../lean/TopologyByExample/Forcing/MeasuredModel/Slots/Digits.lean)
reserve one position to encode a prefix, so the labels in a finite set
are eventually distinguished. The remaining positions are used by tests.
At each level the slalom excludes the chosen tag itself and every value
with the prescribed digit in the designated position. This gives both the
estimate needed by the measured trees and the separation needed to
preserve escaping pairs.

At every stage, an arithmetic submodel containing a given narrow slalom
and the set of primitive recursive codes can be chosen with a good value test.
Apply the [eventual containment lemma](../../../lean/TopologyByExample/Forcing/MeasuredQSet/Free.lean)
to the slices of the slalom, restricted to the possible values at each level.
Use the same slice for every first index and every prefix. Eventually
each restricted slice lies inside the slalom at the chosen countable stage.
Every later member of the ground family eventually misses that slalom and
hence the original one. By the
[narrow bound](narrow-valid.md) the splitting tasks are therefore valid.

For [Miller stages](../../../lean/TopologyByExample/Forcing/MillerValues/Step.lean)
the fan of possible interpretations gives an arithmetic family of small
tests. A common bound on each row and the Fatou lemma with values give
infinitely many successors avoiding the required tests. The small bounding
number follows from preservation of interval tests, while Miller reals added
arbitrarily late give large dominating number. For Laver stages one uses
point tests and cofinally many dominating reals to obtain Borel's conjecture
and large bounding number.

Use three disjoint sets of limits. On the first two put Silver and measured
tree stages respectively. Together with preservation of escapes this gives
[trivial automorphisms](../../../lean/TopologyByExample/Forcing/AutomorphismModels/Silver/Prepared.lean).
For Souslin's hypothesis use the third set to support guesses about thin
sets and compact points, leaving free stages for the small tree forcing.
The [schedule](../../../lean/TopologyByExample/Forcing/ThinSets/Schedule.lean)
preserves the first two allocations. In the other case preserve a ground
Souslin tree throughout. The [four models](handoff.md#trivial-automorphisms-in-6bq-and-9q)
are obtained by varying these two choices independently.

## Point tests with a large splitting number

The [schedule](../../../lean/TopologyByExample/Forcing/AutomorphismModels/Silver/SlotSchedule.lean)
for induced automorphisms leaves a choice of forcing on unboundedly many
stages between the splitting tasks. Each property supplied at every stage
of the chosen iteration then holds cofinally. In 4Q we use the forcing
with good families. Its unsplit reals make the splitting number large.
This precludes the value tests used for 6BQ and 9Q, which keep a small
splitting family. The splitting tasks themselves only require eventual
avoidance of narrow slaloms by a tail of the ground family.

Write $k(q)$ for the prescribed length and $p(q)$ for the previous one,
with $p(0)=0$. For each record in the ground family
[code its forbidden digit](../../../lean/TopologyByExample/Forcing/MeasuredModel/Slots/Points/Code.lean)
at place $q$ in bits $[p(q),k(q))$ of a point of Cantor space. Start with
the low bit and pad the block with zeros. Two estimates relate the lists
of strings tested at these lengths to the slaloms of the original construction.

* [In the ground model](../../../lean/TopologyByExample/Forcing/MeasuredModel/Slots/Points/Ground.lean)
  each string in a list of length-$k(q)$ strings can end in the code of
  at most one digit. Form the tags of this digit in each of the $q+1$
  slots. This costs a factor of at most $q+1$ in the list size, preserving
  narrowness. Freeness eventually puts all these tags in the record's
  slalom. This slalom omits the tag of the forbidden digit in the record’s
  chosen slot, so the point eventually avoids the narrow lists from
  the submodel over which the record is free.
* [In the extension](../../../lean/TopologyByExample/Forcing/MeasuredModel/Slots/Points/Avoiding.lean)
  take a narrow slalom in a suitable countable submodel and a record whose
  point avoids the narrow lists there. For each value of the slalom take
  its first $q+1$ digits, and for each digit list every string ending in
  its code. There are at most $2^{p(q)}$ possible prefixes. The factor
  $(q+1)2^{p(q)}$ is still narrow. Eventually the point misses the list,
  so none of the selected digits is forbidden. The slalom is then
  contained in the record's slalom place by place. All later functions
  eventually avoid it.

The [iteration](../../../lean/TopologyByExample/Forcing/MeasuredModel/Slots/Points/Stages.lean)
supplies such submodels at every stage. The measured splitting tasks,
Silver forcing, measured trees, totally proper stages and forcing with
good families all preserve the point tests at these same lengths.
The tasks therefore remain valid. In [4Q](handoff.md#trivial-automorphisms-in-4q)
the stages are also almost bounding, so the ground reals stay unbounded.
Consequently $\mathfrak b=\aleph_1<\mathfrak s$, and the splitting tasks
give both the uncountable $Q$-set and the small meagre cover.

## Weighted hits in 2BQ and 6BQ

The [four models](../../../lean/TopologyByExample/Forcing/HitSystems/Weighted/Rows.lean)
formalise the argument of [Perfect normality, part 4, §5](../universe-principles/perfect-normality-4.md).
We need to keep a countably compact dense system while adding an uncountable
$Q$-set and making Borel's conjecture hold. The splitting tasks use finite
trees of possibilities. The number of points involved at a stage need not
have a uniform bound.

A [mass](../../../lean/TopologyByExample/Forcing/HitSystems/Weighted/Basic.lean)
is a nonempty finite multiset of countable ordinals with the uniform
distribution on its entries. Each compact test is a finite union of basic
neighbourhoods. Call a family of masses unbounded if every compact test
misses the whole support of some member. For **weighted hits**, fix such
a family in the model and a tolerance $t=1/(k+1)$. At every sufficiently
late point each basic neighbourhood must carry at least $1-t$ of some
member. Both the family and the tolerance can affect the threshold.

A full system obtained from diamond has weighted hits by applying the
ordinary limit property to the supports. Conversely, test singleton masses
with $t=1/2$ to recover hits by points. This suffices for countable
compactness. [Trimming](../../../lean/TopologyByExample/Forcing/HitSystems/Weighted/Trim.lean)
gives a useful strengthening. Suppose every compact test carries at most
$t/2$ of some member. Take all restrictions retaining at least $1-t/2$.
These form an unbounded family, since one can discard the entries of the
test. A hit at tolerance $t/2$ for a restriction gives one at tolerance $t$
for the original mass.

### Approximation on compact tests

Take a sequence of masses and a free ultrafilter on the indices. For
a fixed compact test $D$ and $\varepsilon>0$ there is a
[finite mass](../../../lean/TopologyByExample/Forcing/HitSystems/Weighted/Atoms.lean)
$G$ such that for each closed $K$,

$$
  \mu_i(D\cap K)\leq \mu_G(K)+\varepsilon
$$

eventually along the ultrafilter. The index set on which the estimate holds
can depend on $K$. The points of $D$ lie below a countable ordinal. Assign
them positive rounding units of total at most $\varepsilon/2$. At each
point take the largest multiple of its unit which every neighbourhood
carries eventually. Choose a neighbourhood where the next multiple fails
eventually and pass to a finite subcover. Among the retained centres outside
$K$, disjoint neighbourhoods inside $D\setminus K$ give a lower bound on
the omitted mass. The finite cover gives the corresponding upper bound
on the mass of $D$. Round the retained weights down with total
error at most $\varepsilon/2$, then normalise if their sum is positive.
Points where some neighbourhood is eventually missed have weight zero. The construction permits a specified
spare point outside the forbidden set if all weights round to zero.

For the [Souslin tree forcing](../../../lean/TopologyByExample/Forcing/HitSystems/Weighted/Tree.lean)
the sequence comes from extensions leaving finitely many branches free.
Choose $D$ maximising its eventual mass to within $t/4$. Comparison with
$D\cup K$ and approximation with error $t/4$ show that if a compact test
eventually carries more than $t$ then it carries more than $t/2$ of $G$.
The sequence can eventually miss a neighbourhood of each point below a
given countable ordinal, so $G$ can have support at or above that bound.
This supplies the capturing sets in the [tree argument](../../../lean/TopologyByExample/Forcing/HitSystems/TreeSettlement.lean).
To find hits at tolerance $t$ one first finds a level admitting escape
at tolerance $t/2$, then trims. The capturing argument at this stricter
level uses tolerance $t/4$.

### Passing from successors to a stem

A different issue occurs for Laver and Mathias forcing. For a definable
relation $R(j,F)$ admitting masses $F$ at arbitrarily large natural numbers
$j$, a [single compact test](../../../lean/TopologyByExample/Forcing/HitSystems/Weighted/Tight.lean)
captures all but a prescribed error for arbitrarily late pairs.

To see this, fix a large integer $m$ and suppose a test $D$ carries at
least $r/m$ for arbitrarily late pairs, where $r+4\leq m$. If no test can
raise $r$ by one, then for each compact test $K$, eventually the mass on
$D\cup K$ is below $(r+1)/m$. Restrict to pairs passing the old bound on
$D$. Writing the mass on $D$ as $(r+a)/m$, the proportion on $K$ after
deleting $D$ is at most $(1-a)/(4-a)\leq1/4$. Thus each tail of the
restricted family admits hits at tolerance $1/2$ by trimming. Take a point
beyond all the thresholds, using the definability of the countably many
requirements in the model. Its first neighbourhood carries at least half
of some residual mass in every tail, contradicting the eventual quarter
bound. Induction from $r=0$ now gives proportion $(m-3)/m$.

Apply the approximation on this compact test to complements of open sets.
A [single mass at the stem](../../../lean/TopologyByExample/Forcing/HitSystems/Weighted/Selection.lean)
can serve all the finite unions of neighbourhoods needed for pure decisions.
The allowed error at length $j$ is $t(j+1)/(j+2)$. The gap to the next
error pays for the approximation. In the Laver case we retain infinitely
many successors for a given neighbourhood. For Mathias forcing we need
the conclusion after every further shrinking of the reservoir. For each
basic neighbourhood index use the estimates simultaneously for all subsets
of the finite support, then diagonalise over the indices in the model.

### Splitting and limits

For a [splitting task](../../../lean/TopologyByExample/Forcing/HitSystems/Weighted/Assign.lean)
start at a level deciding masses outside a test and work back towards
the prescribed level. At height $j\geq1$ use tolerance
$\delta_j=t(1-2^{-j-1})$ and average the successors with error
$\varepsilon_j=t/2^{j+3}$. A set missing at most $\delta_j$ at the parent
has mean missing mass at most
$\delta_j+\varepsilon_j=\delta_{j+1}-\varepsilon_j$ at the children.
Thus at least a fraction $\varepsilon_j/t$ of the children pass the
next test. The thinning hypothesis retains enough of them at the cost of
one unit of norm. For a level of size at most $b$, one further average
with error $t/(4b)$ and a test at that same tolerance give missing mass
at most $t/2$ at every node on the level.

At a [limit stage](../../../lean/TopologyByExample/Forcing/HitSystems/Weighted/Limit.lean)
the earlier generic determines which masses are still possible. Quotient
density makes this family unbounded. Each finite set carrying at least
$1-t$ of a possible mass is itself a possible value of the corresponding
table of finite sets, with the same condition. The original reflection and
fusion argument for finite sets therefore applies.

The [schedule](../../../lean/TopologyByExample/Forcing/HitSystems/Weighted/Schedule.lean)
uses Laver stages cofinally for Borel's conjecture. For large splitting
add cofinally many Mathias stages. For Souslin's hypothesis add cofinally
many stages destroying all Souslin trees from the preceding extension.
The iteration keeps weighted hits, giving CD in all four cases.

## Organisation

The coordinator owns shared interfaces,
model records, the per-profile report, integration and validation. For each
parcel give a short mathematical argument first, then check the original
claim against the compiled library. Reuse existing models, preserve their
hypotheses, and isolate any gap before extending a construction.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
