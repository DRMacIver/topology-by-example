# Free sets for the old relations

There is a [joint model](../../../lean/TopologyByExample/Forcing/FreeBranches/Result.lean)
of $K,L,X$. In it
$\mathfrak s=\mathfrak b=\operatorname{cov}(\mathcal M)=\mathfrak c=\aleph_2$
and $2^{\aleph_1}>\mathfrak c$. There is no Souslin tree. In particular,
even with this strict inequality it is consistent that a compact
Hausdorff space is perfectly normal exactly when it is hereditarily
separable. Indeed, $K$ gives one direction. A perfectly normal compact
Hausdorff space has countable spread, so the
[countable spread characterization of $L$](conditional.md#separability-and-countable-spread)
gives the other.

The proof of $L$ uses the [free or bounded principle](../../../lean/TopologyByExample/Forcing/HereditaryRows/Principle.lean).
Write $W=\omega_1$ and consider a relation $S$ on $W$, keeping only
pairs in increasing order. Call a set free if no two of its members are
related, and bounded if for every finite subset there is a common strict
upper bound in $S$. The principle asks for an uncountable free or bounded
set. It [suffices](../../../lean/TopologyByExample/Forcing/HereditaryRows/FreeReduction.lean)
to consider thin relations. These have only countable bounded sets,
and arbitrarily large ordinals avoid the successors of any prescribed
finite set.

Two [variants](#keeping-a-small-bounding-number) give $L$ with
$\mathfrak b=\aleph_1$ and either value of $\mathfrak s$ at
$\mathfrak c=\aleph_2$. Both have $2^{\aleph_1}>\mathfrak c$,
$\operatorname{cov}(\mathcal M)=\operatorname{non}(\mathcal M)=\mathfrak c$
and no Souslin tree. The small bounding number now rules out $K$.

## One preparation for many relations

Under CH there can still be more than $\aleph_2$ thin relations.
We use a [countably closed preparation](../../../lean/TopologyByExample/Forcing/FreeBranches/Unions.lean)
to deal with all the old ones at once. This implements the branch idea
of [the earlier argument](../universe-principles/perfect-normality-20.md)
directly at a stage of a countable support iteration. We can work
with relations already in the intermediate model.

The [tag](../../../lean/TopologyByExample/Forcing/FreeBranches/Tags.lean)
at rank $\alpha$ for $S$ records $\alpha$, its $S$-predecessors, and
all finite subsets of $\alpha+1$ with a common strict upper bound in
$S$. The bound may be arbitrarily far above $\alpha$. The tags are
hereditarily countable. An index for $S$ is a set of such tags, at
least one at each rank.

A [condition](../../../lean/TopologyByExample/Forcing/FreeBranches/Order.lean)
assigns labels in $W$ to countably many tags on specified indices.
On each index the labels strictly increase with the ranks, and each
rank occurs at most once. Indices sharing a label agree on its tag
and on the entire labelled past below it. An extension keeps all old
records. On each index, all records up to any of the old labels must
come from one old index, the same one throughout this initial segment.
An index already in use must copy itself. Above the old labels one can
[append a fresh tag](../../../lean/TopologyByExample/Forcing/FreeBranches/Extend.lean)
of sufficiently high rank on any index.

A directed union still respects this extension rule. For a new index,
its first appearance in any extension of the given condition fixes how
its old segment can be copied. To get
[paired master conditions](../../../lean/TopologyByExample/Forcing/FreeBranches/Pic.lean),
take a countable directed family in the first elementary submodel
meeting its dense sets, and its isomorphic image in the second. The
isomorphism fixes tags and labels. An index mapped back into the first
model must be fixed, since the two sets of tags agree there and the
model sees any difference between them. Thus the two unions agree on
shared indices. Taking both together merely duplicates branches.

## Chains of labels

Suppose an unbounded set of labels has each pair on a common branch.
[One branch carries them all](../../../lean/TopologyByExample/Forcing/FreeBranches/Capture.lean).
The proof works even in a [further ccc extension](../../../lean/TopologyByExample/Forcing/FreeBranches/CccCapture.lean).

Otherwise choose for each index $i$ a label in the chain missing from
$i$. By the countable chain condition there is in the model just after
the preparation a countable set of possibilities for each missing label.
In that model give each index a countable ordinal strictly above its
possibilities as a cutoff.

Start with a condition in the preparation filter recording at least
one label of the chain. Strengthen it in the filter to a condition $q$
such that, for every index in use in $q$, some label of $q$ is above
its cutoff. This label can occur on any index. The request can be
expressed by a name for the cutoffs, and can always be met in the
filter for each index separately. To meet all requests, first strengthen
in the filter to force that each request can be met densely. In the
ground model deal with the countably many indices of a condition, then
repeat for indices introduced along the way. The
[union](../../../lean/TopologyByExample/Forcing/FreeBranches/Fusion.lean)
of the resulting sequence works. This makes the desired conditions
dense below the strengthening.

Pick a label of the chain above all labels of $q$. On its branch
every earlier label of the chain occurs. The part through the labels
of $q$ is copied from one index $i$ of $q$. This index is in use
since at least the starting label must be copied. So the label chosen
as missing from $i$ is below some label of $q$ and must also be copied
from $i$, a contradiction.

## The common relation

Put an edge between labels if the corresponding ranks are related
on some branch. Every branch through the upper label then
[sees this edge](../../../lean/TopologyByExample/Forcing/FreeBranches/Relation.lean).
In particular, labels with a common upper bound occur on one branch.
An uncountable bounded set would therefore be carried by one index.
Take a finite subset and a branch witnessing a common upper bound.
This branch and the chosen index agree through the largest label of
the finite set. Its tag [transfers the upper-bound test](../../../lean/TopologyByExample/Forcing/FreeBranches/Preimage.lean).
So the original relation would have an uncountable bounded set.
Countable closure [prevents this](../../../lean/TopologyByExample/Forcing/FreeBranches/Preserve.lean):
if a condition forced such a set, a descending recursion of length
$\omega_1$ deciding arbitrarily high members would already give one
in the ground model.

For a finite set of forbidden labels, the corresponding ranks on a
fixed branch form a finite set in the ground model. Arbitrarily high
tags on that branch avoid all their successors. Adding such a tag
with a fresh high label is dense. Thus the [common relation is thin](../../../lean/TopologyByExample/Forcing/FreeBranches/Common.lean)
and the partial maps from ranks to labels have the following extra
property. Above any cutoff, each has a value avoiding the successors
of the forbidden labels, with preimage also above the cutoff.

## Free sets and the iteration

Now force with a finite free set and finitely many bounded sets as
promises. New points must avoid the promises. Since the promises
have countable union, the extra property lets us put arbitrarily high
points from any chosen branch into the free set. Its preimage on each
branch is therefore uncountable and free for the old relation.
The [second forcing](../../../lean/TopologyByExample/Forcing/FreeBranches/Successor.lean)
has the countable chain condition and, by CH, has a copy on $W$.
The [combined forcing](../../../lean/TopologyByExample/Forcing/FreeBranches/Step.lean)
satisfies the proper isomorphism condition.

Start with CH and $2^{\aleph_1}>\aleph_2$. In the
[iteration of length $\omega_2$](../../../lean/TopologyByExample/Forcing/FreeBranches/Iteration.lean)
use these combined forcings cofinally often, interleaved with Cohen
and Mathias reals. CH holds at all proper stages, and the strict
power inequality survives to the end. Every thin relation in the final
model [appears at an earlier stage](../../../lean/TopologyByExample/Forcing/FreeBranches/Final.lean)
where it is already thin, so it gets an uncountable free set.

At limit stages the [joint iterand](../../../lean/TopologyByExample/Forcing/ThinSets/Joint/Iteration.lean)
supplies the four principles $FP,SQ,TI,PP$. The
[implications](../universe-theorems.yaml) give $A$ from $FP,SQ$,
then $K$ from $A,TI$ and the large bounding number. The point family
principle gives $N$. Thus $A,B,J,K,L,N$ hold in a single model.

## Keeping a small bounding number

The [two further iterations](../../../lean/TopologyByExample/Forcing/FreeBranches/SmallBounding.lean)
use Filter Miller forcing and Cohen reals for $\mathfrak s=\aleph_2$,
or the narrow set order at both kinds of real forcing stages for
$\mathfrak s=\aleph_1$. The limit stages are unchanged. To preserve
the small bounding number, and in the second case also the small
splitting number, we verify the hypotheses of the
[row preservation theorems](../../../lean/TopologyByExample/Forcing/ProperPreservation/Intervals.lean)
for the combined forcing.

Fix a relation on the natural numbers, thought of as a sequence
of rows, and a second relation $r$. Given a name for a set meeting
each row, use a table of pairs $(a,j)$ where condition $a$ forces
membership of $j$. In each row the answers must be dense, so every
condition extends to one giving an answer in that row. Seek a
countable family of tests, each a set of natural numbers meeting
every row. Suppose $H$ meets each test and contains $j$ whenever
$i\in H$ and $i\,r\,j$. The answers with $j\in H$ should be predense.

Work first in the second forcing. Write a condition as $(s,F)$,
where $s$ is the finite free set and $F$ the finite family of bounded
sets to be avoided. Take a [maximal antichain of answers](../../../lean/TopologyByExample/Forcing/FreeBranches/SmallAnswers.lean)
for each row. There is a single countable ordinal $\delta$ above all
the points in the stems and promised sets of those answers. Call any
answer satisfying this restriction small. Every condition is compatible
with a small answer in each row.

[Cut down](../../../lean/TopologyByExample/Forcing/FreeBranches/Responses.lean)
the stem to $s\cap\delta$ and add the set of predecessors of each
discarded point to the promises. Each such set is bounded. A small
answer compatible with the resulting condition is compatible with
the original one. Indeed, its new points avoid the added predecessor
sets, so they are unrelated to the discarded points. The discarded
points themselves are above all the promises of the answer.

There are only countably many possible restricted stems. Fix one
and a length $w$ for the list of promises. Put $i$ in the test
if, for every list of that length, there is a compatible small
answer with value $j$ such that $i\,r\,j$. By the preceding reduction,
these [tests suffice](../../../lean/TopologyByExample/Forcing/FreeBranches/Tests.lean)
provided they meet every row.

For this last step, suppose every list, of any finite length,
allows a compatible small answer of some prescribed kind. Give
each such answer a natural number as cost. For lists of length $w$
the [cost needed is bounded](../../../lean/TopologyByExample/Forcing/FreeBranches/Bounds.lean).
Otherwise, for each $n$ take a list allowing no such answer of
cost below $n$. Take the [coordinatewise limits](../../../lean/TopologyByExample/Forcing/FreeBranches/Clusters.lean)
along a nonprincipal ultrafilter on $\omega$. Each limit set is
bounded since any finite subset occurs together in some term.
An answer for the limits works for arbitrarily late lists, since
its compatibility only requires finitely many new points to avoid
the promises. This contradicts the choice of the lists.

Apply this observation to [two kinds of rows](../../../lean/TopologyByExample/Forcing/FreeBranches/RowTests.lean).

* For bounding alone, use the [directed rows](../../../lean/TopologyByExample/Forcing/ProperModels/Subgraphs.lean).
  In a given row take the answer value as cost. A finite set of
  values suffices. A common $r$-predecessor in the row passes the test.
* For bounding and splitting together, row $m$ consists of
  codes for $[l,k)$ with $l>m$ and colour zero or one. We allow
  empty intervals. Refinement increases $l$ or decreases $k$ or
  both, allowing equality, and preserves the colour.
  For the fixed stem there is one colour available in every row
  for every list. Otherwise combine two obstructing lists and take
  the larger row index. Bound the right endpoint for that colour
  as above. The interval starting at $m+1$ with the resulting
  bound as right endpoint passes the test.

Finally, in the [two-step forcing](../../../lean/TopologyByExample/Forcing/FreeBranches/TwoStep.lean),
evaluate the table in the first extension. The tests there have a
real code, hence a ground model code by countable closure. Below a
suitable strengthening of the first coordinate this code works for
the original table. By properness of the combined order these
[local tests give row preservation](../../../lean/TopologyByExample/Forcing/FreeBranches/Preservation.lean).
The final models again satisfy $L,A,B,J,N$.

## Small splitting and large bounding

A [fourth model](../../../lean/TopologyByExample/Forcing/FreeBook/Result.lean)
satisfies $L$ and
$$
\mathfrak s=\aleph_1<\mathfrak b=\operatorname{cov}(\mathcal M)
=\mathfrak c=\aleph_2<2^{\aleph_1}.
$$
We separate the two kinds of forcing used above. First do all the
countably closed preparations. Then use finite supports to add free
sets and Hechler reals. The difficulty is that the relations for which
we need free sets can depend on reals added in the second iteration.

### Preparing names

Work first with one preparation over a ground model $V$. It must
handle every ccc preorder $P$ on $W$ with top $0$ simultaneously.
An order of size at most $\aleph_1$ has such a
[presentation](../../../lean/TopologyByExample/Forcing/FreeBranches/Presentation.lean)
by pulling back its order along a surjection.

For a name for a thin relation, arrange that it
[always names a thin relation](../../../lean/TopologyByExample/Forcing/FreeBranches/TotalName.lean)
by using the empty relation as a fallback. A
[tag at rank $\alpha$](../../../lean/TopologyByExample/Forcing/FreeBranches/NamedTags.lean)
now includes the order on conditions below $\alpha$ in the ordinal
numbering. For the predecessor and upper bound tests, record antichains
of conditions giving positive answers. There are countably many tests,
each antichain is countable and all conditions are countable ordinals,
so a tag is still hereditarily countable. Use the
[family of indices](../../../lean/TopologyByExample/Forcing/FreeBranches/AllIndices.lean)
with tags at all ranks, each recording a single order whose forcing
relation certifies that the tags describe a thin relation.

Let $H$ be generic for this preparation and $G$ generic for $P$
over $V[H]$. In $V[H][G]$ keep the indices
[matching $P$](../../../lean/TopologyByExample/Forcing/FreeBranches/Matching.lean).
The order $P$ is still ccc after countably closed forcing. Thus every
cofinal chain of labels on these branches is captured by one branch.
The capturing index must also match $P$, since its tags agree with
tags recording $P$ at unboundedly many ranks.

### Preserving thinness in the product

If $S$ is thin in $V[G]$, it is
[still thin in $V[H][G]$](../../../lean/TopologyByExample/Forcing/FreeBranches/ClosedProduct.lean).
This works for any countably closed forcing in place of the preparation.
The point is that the proof uses countable closure in $V$. After adding
$G$ first, sequences of old conditions can be new.

Only an uncountable bounded set could spoil thinness. Suppose one
exists, and in $V[H]$ take a table of positive $P$-decisions for
membership in such a set below a condition $p$ in $G$. For each
$\gamma<W$ pick a countable predense family below $p$ deciding
members above $\gamma$. This part of the table belongs to $V$.
The parts satisfy a [finite test](../../../lean/TopologyByExample/Forcing/FreeBranches/ReadDecisions.lean).
Any refinement below $p$ of finitely many decisions can be refined
further to give a common strict upper bound in the old name for $S$.

The test only uses ground model data. By
[countable closure](../../../lean/TopologyByExample/Forcing/FreeBranches/ReflectDecisions.lean)
we can find in $V$ a table with the same properties. Starting below
a condition forcing success, choose one old part at a time by
strengthening the closed coordinate, taking lower bounds at countable
limits. The union need only pass finite tests and supply a predense
family above every $\gamma$. Reading it with $G$ now gives a
[cofinal bounded set](../../../lean/TopologyByExample/Forcing/FreeBranches/RealiseDecisions.lean)
in $V[G]$, a contradiction.

Thus each decoded relation remains thin. Commuting the two generic
filters lets us use the density argument for fresh labels over $V[G]$.
The [common relation construction](../../../lean/TopologyByExample/Forcing/FreeBranches/Simultaneous.lean)
now supplies one thin relation in $V[H][G]$ and partial maps for
every thin relation in $V[G]$.

### Scheduling the free sets

Choose a ground model with definable choice, CH and
$2^{\aleph_1}>\aleph_2$. Iterate these
[preparations](../../../lean/TopologyByExample/Forcing/FreeBranches/Preparation.lean)
with countable supports for $\omega_2$ steps. Write $V_\alpha$
for the intermediate models and $U$ for the final model.
Countable closure and the proper isomorphism condition preserve CH
and the strict power inequality.

Over $U$ build a finite support iteration of length $\omega_2$.
At each stage $\alpha$ the preceding order $P_\alpha$ is ccc, on a
fixed set of size at most $\aleph_1$. Consider all decision tables
for relations on $W$ available in $V_\alpha$. Even if the order
itself appears later, it belongs to some $V_\beta$ for $\beta\ge\alpha$
below $\omega_2$, by bounded supports and the $\aleph_2$ chain condition.
There it is already ccc. Given $G_\alpha$ generic over $U$, each
thin relation read from these tables is thin in $V_\beta[G_\alpha]$.
The preparation at $\beta$ supplies their common thin relation in
$V_{\beta+1}[G_\alpha]$. The [remaining tail](../../../lean/TopologyByExample/Forcing/Iteration/CS/Closed.lean)
is countably closed over $V_{\beta+1}$. Apply the product argument
again to keep the common relation thin in $U[G_\alpha]$.

The [families of tables](../../../lean/TopologyByExample/Forcing/FreeBook/Prepared.lean)
form a sequence in $U$. Schedule cofinally many stages for Hechler
forcing and cofinally many for adding free sets for these common
relations. If the common relation is empty, each partial map already
has an uncountable free domain and a Hechler stage will do.
Every thin relation in the final extension has a
[bounded decision table](../../../lean/TopologyByExample/Forcing/FreeBook/Schedules.lean)
available at all sufficiently late stages. Its inverse image of
a generic free set gives the required uncountable free set. Thus
the free or bounded principle holds, giving $L$ and ruling out
Souslin trees. The [Hechler stages](../../../lean/TopologyByExample/Forcing/FreeBook/Endpoint.lean)
raise both bounding and meagre covering to $\aleph_2$, while the
ccc and the size of the iteration give the desired continuum and
preserve the power gap.

### The support of a splitting real

The same model gives $¬A,¬B,¬N$ by
[supported splitting](../../../lean/TopologyByExample/Forcing/FreeBook/Splitting.lean).
Write $\kappa=\omega_2$. Fix an injection $\pi:\kappa\times\omega\to\kappa$
and let bit $n$ of row $i$ be the
[bit of the generic filter](../../../lean/TopologyByExample/Forcing/FreeHechler/Flip.lean)
at stage $\pi(i,n)$. It records whether the filter contains the least
ordinal with an incompatible partner in that stage order.
The proof works with the presentations of the
stage orders already used to show $\mathfrak s=\aleph_1$.

For a countable elementary submodel $K$ containing these parameters
we allow $K\cap\kappa$ as support for relations on $W$ read by old
decision tables using only conditions in $K$. Take the models from
a fixed family of [Skolem hulls](../../../lean/TopologyByExample/Forcing/FreeBook/Hulls.lean)
in a sufficiently large well-ordered $H(\theta)$. Given a name for
a relation $Z$, fix a table $D$ of countable antichains giving the
positive decisions for its pairs. Take $K_\delta$ to be the hull
of the common parameters, $D$ and all ordinals below $\delta$.
For countable $\delta$ this hull contains each condition of each
entry indexed below $\delta$. Thus $Z\cap\delta^2$ has support
$K_\delta\cap\kappa$. This gives countable supports for countable
relations by taking $\delta$ sufficiently large.

More precisely, code $K_{\omega_1}$ injectively into $W$ and
let $a:W\to\kappa$ recover its ordinals below $\kappa$ from their codes.
Choose a bound in $W$ on the codes for each $K_\xi$, $\xi<W$.
Given any $f:W\to W$ in the extension take a nonzero limit
$\delta<W$ closed under $f$ and the function giving the bounds.
By continuity $a[\delta]$ contains $K_\delta\cap\kappa$. This is
the [sequence condition](../../../lean/TopologyByExample/Forcing/FreeBook/Chain.lean)
on supports.

Finally consider an infinite set of
[first-difference levels](../../../lean/TopologyByExample/Forcing/SplittingCompacta/Internal.lean)
read from three supported relations. Row $i$ must split it whenever
$i$ lies outside their three supports. By elementarity and injectivity
every $\pi(i,n)$ then lies outside the union of the three models.
Suppose some condition forces that the levels are infinite but
one colour is missing past a fixed integer. Through this condition
choose [two generic filters](../../../lean/TopologyByExample/Forcing/FreeBook/Simultaneous.lean)
agreeing on all three models and giving opposite bits off the union
apart from finitely many stages. Indeed, in the construction for a
single model, at each stage belonging to some model use one of those
containing the stage with largest intersection with $W$. Agreement on
its countable ordinals gives the required agreement at this stage for
all the others. Outside the union use any model to get opposite bits.
The two filters give the same three relations and hence the same
infinite set of levels. Their rows are eventually complementary,
contradicting the forced omission.

### The two choices of bounding number

We can keep $L,¬A,¬B,¬N$ with $\mathfrak s=\mathfrak b=\aleph_1$.
In the finite support iteration replace the Hechler stages by the
[forcing of sequences avoiding narrow sets](../../../lean/TopologyByExample/Forcing/FreeNarrow/Iteration.lean).
These stages still give $\operatorname{cov}(\mathcal M)=
\operatorname{non}(\mathcal M)=\aleph_2$. Both kinds of stage
preserve the catching families used to keep the bounding number
small. Their presentations again allow the simultaneous agreement
argument above.

For either value of $\mathfrak b$ we can also have
$2^{\aleph_1}=\mathfrak c=\aleph_2$. Starting from GCH,
[schedule individual thin relations](../../../lean/TopologyByExample/Forcing/FreeHechler/Mixed.lean).
The same support argument applies in the
[Hechler](../../../lean/TopologyByExample/Forcing/FreeHechler/Endpoint.lean)
and [narrow](../../../lean/TopologyByExample/Forcing/HereditaryRows/NarrowRow.lean)
cases.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
