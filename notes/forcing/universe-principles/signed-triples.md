# Witnesses for signed triples involving sequential compactness

Each combination below has a [joint witness](../universe-theorems.yaml)
in Lean. The proofs use the same intermediate stage for many different
names, chosen by closing the stage under a choice of witnesses.

## 1. The Menger product in the two large Martin models

Put $\kappa=\aleph_3$. The [two models](../../../lean/TopologyByExample/Forcing/UniverseSpectrum/Joint/TallMartin.lean)
come from a finite-support ccc iteration of length $\omega_3$ with
iterands on $\omega_1$. The first ground satisfies GCH. The second is
the intermediate model after the [first two steps of Model 6b](../../../lean/TopologyByExample/Forcing/UniverseSpectrum/Joint/TallNsv.lean), with a
$\sigma$-centred NSV tower. In both grounds
$2^{\aleph_1}=\aleph_2$ and $2^{\aleph_2}=\kappa$. Each nice name for a
ccc preorder on $\omega_1$ with top zero is treated cofinally often, and the iteration
gives $\mathrm{MA}(\aleph_1)$.

Every family of fewer than $\kappa$ reals in the extension consists of
reals from a single intermediate stage. This follows from the ccc and
regularity of $\kappa$. A later treatment of Cohen forcing supplies a real
splitting every infinite subset of $\omega$ from that stage.
In particular $\mathfrak c\ge\kappa$. Counting names gives
$2^{\aleph_2}\le\kappa$, so
$\mathfrak r=\mathfrak c=\kappa\ge\mathfrak d$. The
[reaping bound](../../../lean/TopologyByExample/Forcing/SmallSplitting/Reaping.lean)
and [product rule](../../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/MengerAlphaRules.lean)
give $\neg Mp$. We obtain $V,\neg Mp$ together with $\neg D,C,Co,K,N,L$.
The second construction also gives $\neg J$.

### The two uses of reflection

The same reasoning for $V$ and the upper bound on $\mathfrak s$ works
for all the iterations in §§1–3 before any final tree forcing.
In each case $\mathfrak t>\aleph_1$ and each family of at most $\aleph_2$
infinite subsets of $\omega$ has a simultaneous splitter.

A family of at most $\aleph_1$ reals can be coded by a subset of $\omega_1$.
For any definable choice problem on such codes with a real solution
for every code, [choose a stage](../../../lean/TopologyByExample/Forcing/NarrowColumns/Stage.lean)
closed under taking solutions. Indeed there are at most $\aleph_2$ codes
at an initial stage, by counting names. Bound the stages of their solutions
and repeat for $\omega_2$ steps. At the supremum every code has appeared
earlier since a nice name uses at most $\aleph_1$ coordinates. Parameters in the
choice problem can belong to the final model.

Over this stage the ccc lets us represent each real by a nice name
using only countably many conditions. The **shadow** at a condition
is the set of integers which some stronger condition forces into the
real. There are at most $\aleph_1$ shadows, determined by the
[compatibility traces](../../../lean/TopologyByExample/Forcing/NarrowColumns/Iterations.lean)
on those conditions. At a successor, group conditions by the value
of their last coordinate. For each test take a maximal antichain among
the projections of its common refinements with conditions in the group.
This antichain is countable. Within the group, compatibility with the
test amounts to compatibility of the projection with some member of
the antichain, since the last coordinate is fixed. Apply the inductive
bound to the union of the antichains. At a limit the test conditions are bounded
or their supports supply a countable cofinal sequence. In the latter
case every finite support is bounded by a member of that sequence.
These bounds apply also to the quotient over an initial stage.

For [splitting](../../../lean/TopologyByExample/Forcing/NarrowSplitting/Family.lean)
choose simultaneous splitters for the infinite rows of each code.
The chosen stage contains a splitter for the infinite shadows of any
name. For an infinite interpretation every shadow at a condition in
the generic filter is infinite. On either side of the splitter it
contains arbitrarily large integers, and each such integer can be
forced into the interpretation. Genericity therefore gives a splitting
family consisting of the infinite reals of the stage. Its size is at
most $\aleph_2$.

For [splitting columns](../../../lean/TopologyByExample/Forcing/NarrowColumns/Columns.lean)
fix a free filter $F$ and a family $K$ dense in the infinite subsets of
$\omega$ ordered by inclusion. For each code choose an element of $K$
almost contained in every row belonging to $F$. Since $\mathfrak t>\aleph_1$,
these at most $\aleph_1$ members of a free filter have an infinite
pseudointersection. Refine it using density of $K$. Let $C$ be the reals at the resulting
stage. Given $A\in F$ and $B\subseteq\omega$ such that every superset
of $B$ in $C$ belongs to $F$, code the shadows of both names together.
At conditions in the generic filter the shadows of $A$ contain $A$,
and those of $B$ are supersets of $B$ in $C$. Thus all these shadows
belong to $F$. The chosen element of $K$ meets each shadow infinitely,
so by genericity it meets both $A$ and $B$ infinitely. This is the
required test property of $C$. Since $|C|\le\aleph_2$ and
$2^{\aleph_2}=\mathfrak c=\aleph_3$, we get splitting columns, hence $V$.

## 2. The same size bound with a Souslin tree and a failure of J

Start with the second ground from §1. Besides the $\sigma$-centred
NSV tower and the two power bounds it has a Souslin tree.

In the [restricted iteration](../../../lean/TopologyByExample/Forcing/Tall/SigmaBook.lean)
bookkeep relations on $\omega_1$. In the intermediate extension test
whether the relation gives a preorder with top zero admitting a colouring
by $\omega$ into centred pieces. Use the full relation when the test
fails. Any such colouring in the final model appears at a bounded
stage, so some later treatment succeeds. There are at most
$\kappa$ nice names to treat, since $\kappa^{\aleph_1}=\kappa$,
and each can be treated cofinally often.

This gives Martin's axiom for $\aleph_1$ dense sets in $\sigma$-centred
orders of size at most $\aleph_1$. In particular $\mathfrak p>\aleph_1$.
Indeed for an $\aleph_1$-sized centred family of infinite sets with infinite
finite intersections, use finite stems with finite lists of requirements,
extending the stem inside the intersection of the listed sets. Conditions
with the same stem are centred. Require arbitrary lengths and the inclusion
of each requirement. This also proves $C$. The iteration keeps the Souslin
tree, since at successors a $\sigma$-centred poset preserves its ccc, and
at limits the product with the tree is ccc by the finite support argument
(apply the delta system lemma to the supports and use the ccc below a bound
on the root). Thus $\neg O$. The tower remains a $\sigma$-centred NSV tower
by [Compact convergence, §5.5](compact-convergence.md), since the extension
is ccc. The rules $C,NS\Rightarrow NM$ and $NM\Rightarrow\neg J$ apply.

The [joint theorem](../../../lean/TopologyByExample/Forcing/UniverseSpectrum/Joint/TallSigma.lean)
gives $C,\neg O,\neg J,V$. The argument of §1 gives
$\mathfrak s=\aleph_2<\mathfrak r=\mathfrak c=2^{\aleph_2}=\aleph_3$
and $\neg Mp$.

## 3. Keeping V when the tower number falls

Start instead with the GCH ground with a pair of normal binary Souslin
trees $S,T$ whose level product is Souslin, as in
`exists_ctm_gch_souslinPair`. Use the iteration $P$ of §2, omitting the
claim about an NSV tower. It preserves the product as well as each tree.
Write $W$ for the resulting model. Force over $W$ with $S$. The tree $T$
remains Souslin by the product criterion. The last forcing adds no reals,
since countably many maximal antichains are bounded in height. It keeps
$2^{\aleph_2}=\mathfrak c=\kappa$ by counting names.

The final step [eliminates uncountable $Q$-sets](../../../lean/TopologyByExample/Forcing/SouslinExtension/QSet.lean),
so $\mathfrak t$ falls to $\aleph_1$. We use the
[bound on tests](../../../lean/TopologyByExample/Forcing/NarrowColumns/Preservation.lean)
already obtained in $W$. Suppose a condition forces that $\dot F$ is
a free filter and $\dot K$ a dense family. For each stronger condition
$s$, take the sets forced by $s$ into $\dot F$ and the sets which
some extension of $s$ forces into $\dot K$. These give a free filter
and a dense family in $W$, since the tree adds no reals. Choose a
testing family $C_s$ for these, of size at most $\aleph_2$.

The union of the $C_s$ still has size at most $\aleph_2$.
To verify the test in the extension, strengthen a condition to decide
the two sets $A,B$ in the test from §1. If it forces the hypotheses for
the union, then $A$ belongs to its ground filter, and every superset
of $B$ in its own testing family belongs to that filter too. The
ground-model test supplies an element of its dense family meeting
both sets infinitely. Strengthen once more to force this element
into $\dot K$. This proves the test property by density. The
[power bound](../../../lean/TopologyByExample/Forcing/NarrowColumns/Tree.lean)
then gives splitting columns and $V$.

**The other signs.** The last forcing gives $WB$ by
[Perfect normality 11, Proposition 1.2(d)](perfect-normality-11.md).
It also gives $SE,\neg UC$ by the separation and unpredictability theorems
for [tree extensions](../../../lean/TopologyByExample/Forcing/TreeNormality/Extension.lean).
Thus $F,Hp,E,J$ hold. The remaining tree gives $\neg O$, hence $\neg A,\neg N$
by the rules for $WB$, and therefore $\neg C$. A family of $\aleph_1$
reals in the extension is contained in a family of that size in $W$, by
ccc and the absence of new reals. This keeps $\mathfrak s>\aleph_1$ and
$\mathfrak b>\aleph_1$, and likewise $R$ using Borel meagre hulls.
The same argument with $\aleph_2$ in place of $\aleph_1$ keeps
$\mathfrak r=\kappa$, hence $\neg Mp$. The old splitting family still
works. In particular $V$ holds with $\mathfrak t=\aleph_1<\mathfrak s$.

### 3.1. A coherent tree, giving L together with V and F

In the constructible ground choose a coherent binary Souslin tree $S$
by diamond as in the [coherent tree construction](../../../lean/TopologyByExample/Forcing/CoherentTree/Models.lean).
In the iteration before the last step, bookkeep all orders $Q$ on
$\omega_1$ for which $Q\times S$ is ccc. Use a trivial order if the test
fails. The [bookkeeping](../../../lean/TopologyByExample/Forcing/NarrowColumns/CoherentBook.lean)
tests the product directly in the intermediate extension.

This preserves $S$ by induction, using the product criterion at successors
and the same limit argument as in §2. It gives $\mathrm{MA}_{\aleph_1}(S)$
in $W$. Any relevant order and dense sets occur before some later treatment,
where the product must already be ccc since an uncountable antichain would
persist. As usual one reduces to size at most $\aleph_1$ by closing under
witnesses for compatibility and density. The iteration includes the
$\sigma$-centred orders, in particular Cohen forcing. Thus the
cardinal bounds and the pseudointersection argument of §1 still apply.

Force with $S$ last. The [joint theorem](../../../lean/TopologyByExample/Forcing/UniverseSpectrum/Joint/TallCoherent.lean)
uses the [free or bounded principle](../../../lean/TopologyByExample/Forcing/HereditaryRows/Martin.lean)
for $L$, hence $O$, and separation for $F$. The tests from §3 give $V$.
We thus have $L,V,F,Hp,WB,\neg D,Hu,R,SL,S2,P2,\neg Mp$ together.
No second surviving tree is required.

## 4. Failing both sequential compactness assertions with large splitting number

Over GCH first use the [iteration of orders of size at most $\aleph_2$](../../../lean/TopologyByExample/Forcing/Tall/Model.lean).
The filter principle for these orders applied to Cohen and Mathias–Prikry
forcing gives $\mathfrak t=\mathfrak c=2^{\aleph_2}=\aleph_3$.

The [second iteration](../../../lean/TopologyByExample/Forcing/UniverseSpectrum/Joint/TallPadded.lean)
has finite supports and $\omega_2$ blocks of $\omega_3$ stages each.
Each block handles the names for orders on $\omega_1$, using Hechler
forcing as a fallback. In particular each block has a Hechler stage.
Any $\aleph_1$ supports are bounded below some block, so the bookkeeping
gives $\mathrm{MA}(\aleph_1)$. The Hechler reals from a cofinal selection
of $\aleph_2$ stages dominate every function, since every function appears
before one of those stages. Thus $\aleph_1<\mathfrak s\le\mathfrak d\le
\aleph_2$ and counting names gives $2^{\aleph_2}=\mathfrak c=\aleph_3$.
This yields $Co,\neg T,\neg I,\neg Mp$.

The proof of $V$ from §2 no longer applies. In fact $V$ fails. In the
intermediate ground make the binary tree of infinite sets of naturals of
height $\omega_3$, splitting in two at successors and taking infinite
pseudointersections at limits. The second ccc forcing keeps the old
branches, of which there are more than $\aleph_3$. The tree still gives
$TF$ by [Compact convergence 2, §1.1](compact-convergence-2.md). In
particular the greatest lower bound requirement for a new subchain with
a lower bound in the tree holds because that bound is an old node. Its
restriction to the supremum of the lengths in the subchain is another
old node, and is the greatest lower bound. This gives $\neg V$.

## 5. Failing both assertions with a nontrivial remainder automorphism

The [short Mathias iteration](../../../lean/TopologyByExample/Forcing/ShortMathias/Model.lean)
starts with $\mathfrak t=\mathfrak c=2^{\aleph_1}=\aleph_2$ and a Souslin
pair. Construct the tree of infinite sets as in §4 at height $\omega_2$.
Iterate for $\omega_1$ stages with finite supports, using Hechler forcing
at limit stages and Mathias forcing for a free ultrafilter at successors.
The iterands are $\sigma$-centred, so the pair survives. The Hechler
stages supply both dominating functions and reals escaping the old
nowhere dense trees. Every real occurs at a bounded stage, so
$\mathfrak d=\operatorname{non}(\mathcal M)=\aleph_1$.

The Mathias real at each successor is unsplit over the previous stage.
To [build the ultrafilter tower](../../../lean/TopologyByExample/Forcing/ShortMathias/Tower.lean),
take an infinite pseudointersection of the countably many previous
tower elements and split it into two infinite pieces. At a later stage
containing one piece $A$ choose $f:\omega\to A$ with $f(n)>n$. The image
of an unsplit real over this stage is infinite, since $f$ has finite fibres.
The omitted infinite piece witnesses strict descent. The image gives the
next tower element, which is almost contained in, or almost disjoint from,
each old subset of $\omega$. The union of the stages contains every
real, so the resulting tower generates a free ultrafilter.

Finally force with one tree of the pair. This adds no reals and leaves a
Souslin tree. The cardinal bounds and the old branches give $TF$, while
the ultrafilter tower gives $PT$. Thus $\neg T,\neg V,\neg Tr$ hold together.
The [joint record](../universe-theorems.yaml) uses
`ShortMathias.realised_sacks_towerFamily_ultrafilterTower`.

## Names of the models

Other notes and the [table of theorems](../universe-theorems.yaml) name three of these models as follows.

| Name | Theorem |
|---|---|
| `martin-aleph3-V` | `Tall.exists_martin_columns` |
| `nsv-martin-aleph3-V` | `Tall.exists_martin_columns_nsv`; it starts after the first two steps of Model 6b |
| `canjar-qset-tree-by-tree-notree` | `CanjarQSet.exists_ctm_coveredNodes_qset_largeSplitting` |

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
