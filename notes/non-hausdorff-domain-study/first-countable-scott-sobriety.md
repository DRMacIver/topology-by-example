# First countability, local compactness and Scott sobriety

**Every dcpo with a first-countable, locally compact Scott topology is
[sober](../../content/theorems/first-countable-locally-compact-scott-d-space-implies-sober.md).**
This answers Zhengmao He's [Problem 4.6](https://arxiv.org/abs/2612.04077v1)
affirmatively. The [four equivalent existence questions](../../lean/TopologyByExample/OpenProblems/Resolved/FirstScottEquivalence.lean)
TBE-OP-6120, 6121, 6126 and 6127 all have
[negative answers](../../lean/TopologyByExample/OpenProblems/Resolved/FirstCountableScottProfiles.lean).
The original 23 properties give 1,494 profiles, each with a ZFC witness.
The [quasi-Polish extension](quasi-polish.md) asks whether these same
hypotheses also give a convergent strong Choquet strategy.

## Why the sequence is impossible

A sequence converging to every point makes the space irreducible.
Any two nonempty opens contain a common tail. Sobriety gives a generic
point, hence a **greatest point**, which bounds the whole sequence.
This is [`greatest_of_universal`](../../lean/TopologyByExample/Theorems/FirstCountableScottSobriety.lean).
In particular it contradicts condition 3 below, as checked in
[`not_configuration`](../../lean/TopologyByExample/Theorems/ScottUniversalSequence.lean).

There is also a [direct argument](../../content/theorems/scott-increasing-universal-sequence.md)
using only upper bounds of increasing sequences. List the members
of the countable local bases at the sequence terms. They are dense
open sets, and each nonempty open set contains a member of the list.
An increasing sequence visiting the list therefore converges to
every point. Any upper bound is greatest. The [order formulation](../../lean/TopologyByExample/Theorems/FirstCountableScottOrder.lean)
uses Mathlib's Scott topology on a partial order and also proves that
in a dcpo every irreducible closed set is a unique principal ideal.

There is no contradiction from the size of the compact antichains
alone. The [powerset example](#the-size-condition-can-hold-even-with-a-countable-base)
has all those antichains and a greatest point. A
[second example](#exempting-just-the-greatest-point) realises the
entire sequence configuration with exactly one exception. The
greatest point is allowed to dominate infinitely many terms. On
dropping first countability,
[He's example](#why-first-countability-matters) needs no exceptions.
In fact [all four hypotheses are necessary](#dropping-one-hypothesis)
even if the same compact antichains have to satisfy the stronger
conditions on order tests, countable subsets and simultaneous limits.

The proof of sobriety proceeds by
[choosing an increasing sequence through dense opens](../../content/theorems/first-countable-locally-compact-scott-chains.md).
Its supremum belongs to all the opens. We can require the first term
to lie in any given nonempty open set, so the space is Baire.
Apply the same result in every closed subspace. In an irreducible
one, the neighbourhoods in the countable bases at two points are
all dense. A point in their intersection bounds the pair. The closed
set is therefore directed and has a greatest point.

The [last section](#how-the-choices-fit-together) explains the step
from lower bounds to an increasing sequence. The intervening sections
record the earlier reductions and examples. Statements starting from a
first-countable locally compact Scott dcpo with an unbounded universal
sequence are conditional steps in that investigation.

## An equivalent existence question

Write $x\le y$ when $x\in\overline{\{y\}}$. Say the principal ideal
$\downarrow x$ has **countable tests** if there are open sets $B_j$ of the
ambient space, indexed by natural numbers, such that for $u,v\le x$,

$$
(\forall j,\ u\in B_j\Rightarrow v\in B_j)\quad\Longrightarrow\quad u\le v.
$$

A countable base for the subspace $\downarrow x$ supplies such tests by
lifting each basic open set to an ambient open set.

The Lean theorem [`op6120_iff`](../../lean/TopologyByExample/Wip/Scott6120.lean)
says that the requested profile exists exactly when some first-countable
locally compact Scott dcpo contains a point $x$ and a sequence $(p_i)$ with
all of the following properties.

1. The ideal $\downarrow x$ has no countable tests.
2. The $p_i$ are pairwise incomparable, all above $x$, and converge to
   **every** point of the space.
3. For every $z$ the set $\{i:p_i\le z\}$ is finite.
4. For every finite $F\subseteq\mathbb N$ there is a decreasing sequence
   $(a_k)$ above every $p_i$ with $i\in F$. No lower bound of $(a_k)$
   dominates two distinct terms of $(p_i)$, even if the indices are
   outside $F$.

In particular, every finite subset of the sequence has an upper bound,
and no infinite subset does. For the converse direction of the equivalence,
properties 2 and 3 already suffice. Every two nonempty opens contain a
common tail, so the whole space is irreducible. A generic point would
dominate every term.

In fact the quantifier over $z$ in condition 3 has a particularly
simple meaning once we know universal convergence. If $z$ fails to be
greatest, then $X\setminus\downarrow z$ is nonempty and open, so
it contains a tail. Thus condition 3 is equivalent to the absence
of a greatest point. The [common definition and proof of finiteness](../../lean/TopologyByExample/Theorems/ScottSequenceConditions.lean)
allow a set of exceptions to condition 3, empty by default.

## How a counterexample would give the sequence

[`separable_counterexample`](../../lean/TopologyByExample/Theorems/ScottUniversalSequence.lean)
first reduces the problem to a closed, separable, irreducible subspace
without a greatest point. Indeed, in a closed irreducible set without a
generic point some pair has no common upper bound in the set. Otherwise
the directed supremum would be generic. First countability and
irreducibility give a sequence in the set converging to the pair and to
each of its own terms. Every open meeting the closure of its range thus
contains a tail. This closure contains the pair and inherits the Scott
dcpo structure, first countability and local compactness.

Work in that subspace. The local bases at a countable dense set give a
countable list of nonempty open sets such that each nonempty open contains
a member of the list. Their intersection is empty since a point belonging
to every nonempty open would be greatest. The result on principal ideals
below gives a nonempty open $W$ containing no point with countable tests.
Starting in $W$, refine the list to decreasing nonempty opens $U_i$ with
$U_{i+1}\ll U_i$, where $\ll$ denotes the way-below relation on opens.
Every nonempty open still contains some $U_i$.

The lower-bound argument below gives $x\in W$ and incomparable $p_i\ge x$
in $U_i$ satisfying property 4. Membership in $U_i$ gives convergence to
every point. For each $z$ the open complement of $\downarrow z$ is
nonempty, so it contains a tail. This gives property 3.

## Two sufficient conditions for sobriety

### Countable tests on principal ideals

[`ScottIdeals.soberSpace`](../../lean/TopologyByExample/Theorems/ScottPrincipalIdeals.lean)
proves sobriety for a first-countable locally compact Scott dcpo if, in
each closed irreducible set, points with countable tests are relatively
dense. In particular, **second countability of each point closure suffices**.

Here is the change to the [second-countable argument of He and Zhang](../../content/theorems/second-countable-locally-compact-scott-d-space-implies-sober.md).
Let $A$ be closed and let the compact sets $K_i$ satisfy
$K_{i+1}\subseteq\operatorname{int}K_i$. Choose one point $c_i$ with
countable tests in each $A\cap K_i$. Work in the lower set
$D=\bigcup_i\downarrow c_i$. Combine the tests with the complements of
$\downarrow c_i$. This single list detects $u\le v$ whenever $v\in D$,
even for $u$ outside $D$. Indeed, if $v\le c_i$, the complement test
forces $u\le c_i$ first.

Use the minimal points of $K_i$ belonging to $D$. The countable ordinal
rank induction still works because the lower bound of a subsequence of
points of $D$ belongs to $D$. The delicate step is taking limits of the
columns of finite increasing chains. The set $D$ need not be closed.

At a minimal point $y$ record an index $m$ with $y\le c_m$, together
with the truth value of each test at $y$. For a positive test $B_j$ also
record a finite cover of $K_i\setminus B_j$ by tests missing $y$. Such
tests cover because every point of $K_i$ below $y$ equals $y$. Compactness
gives finiteness. The existing finite-chain selection argument stabilises
these countably many records one at a time. The extra index traps each
column eventually in a compact $K_i\cap\downarrow c_m$ inside $D$.
A cluster point there has exactly the eventual test values, by the
finite covers. Comparing adjacent columns gives increasing cluster points,
whose supremum belongs to $A$ and to the saturation of every $K_i$.

Local compactness and irreducibility let us nest such compact
neighbourhoods inside any sequence of opens meeting $A$, provided the
points with tests are relatively dense. Thus all the opens have a common
point in $A$. Applying this to local bases at any two points gives a
common upper bound in $A$, hence a generic point.

### A finite bound on incompatible lower bounds

For a decreasing sequence $a$ put $L(a)=\bigcap_k\downarrow a_k$. Call
two members incompatible in $L(a)$ if no member of $L(a)$ dominates both.
Suppose that for each $x$ there is a finite bound $n(x)$ on the size of
a pairwise incompatible family in $L(a)\cap\uparrow x$, uniform over
all decreasing $a$. The [lower-bound proof](../../lean/TopologyByExample/Theorems/ScottLowerBounds.lean)
gives the Baire property on every closed subspace of a core-compact Scott
dcpo under this hypothesis, and sobriety with first countability. If every
bounded decreasing sequence has an infimum, the bound $1$ works everywhere.

The [coherent proof](../../journal/00102-first-countable-scott-sobriety/article.md)
uses greatest ultrafilter limits to get an increasing chain. Here we use the
[grid of decreasing sequences](../../lean/TopologyByExample/Theorems/CoherentLocalScottGrid.lean)
and keep all lower bounds. Given nonempty $U_{i+1}\ll U_i$ with empty
intersection, the grid supplies decreasing columns $a^i$ such that
$L(a^i)\subseteq L(a^{i+1})$ and $L(a^i)$ meets $U_i$. Write
$E=\bigcup_i L(a^i)$.

At each depth $i$ some $q\in E\cap U_i$ has no extension in $E$ meeting a
sufficiently late $U_j$. Otherwise one could successively extend points
in $E\cap U_i$ into arbitrarily late opens and take the directed supremum.
Choose such points successively beyond all earlier cutoffs. No pair has a
common upper bound in $E$. The Scott lower-bound lemma applied inside
$U_1\ll U_0$ gives a subsequence above one $x\in U_0$. Every finite
subset lies in a single $L(a^i)$, giving property 4 and violating any
proposed bound at $x$. The Lean argument also works relative to a closed
set and allows an auxiliary lower subset meeting all the opens.

## Why the Scott hypothesis matters

**First countability and local compactness alone allow all four properties.**
The [tail example](../../lean/TopologyByExample/Spaces/ScottTailModel.lean)
is even a $d$-space. It has the following points, ordered by the indicated
relations and their consequences.

* There is a root $x$ above an antichain of leaves, one leaf for each
  subset of $\mathcal P(\mathbb N)$.
* The incomparable $p_i$ all lie above $x$.
* For each $n$ there is a descending column
  $a_{n,0}>a_{n,1}>\cdots$ above exactly the terms $p_i$ with $i\le n$.
  Points in different columns are incomparable.

The leaves ensure that $\downarrow x$ admits no countable tests. Such
tests would assign distinct subsets of $\mathbb N$ to all the leaves,
contradicting Cantor's theorem. Every point dominates only finitely many
terms. The lower bounds of a whole column are the leaves, the root and the
terms below that column. None dominates two terms.

Declare the opens to be the empty set and the upper sets containing a
tail of $(p_i)$. This gives the stated specialisation order, since the
complement of every principal ideal is open. At every point $y$ a
countable neighbourhood base consists of

$$
\uparrow\!\bigl(\{y\}\cup\{p_i:i\ge n\}\bigr),\qquad n\in\mathbb N.
$$

These sets are open and compact. The sequence converges to $y$, so a
tail together with $y$ is compact, and taking its upward closure preserves
compactness. Every nonempty directed set has a maximum. Consequently
every upper set is Scott open, including the singleton $\{a_{0,0}\}$,
which misses every term. This is exactly where the example fails the
original hypotheses.

## Why first countability matters

[He's locally compact Scott dcpo](../../content/spaces/he-dcpo/index.md)
has a [countable $\pi$-base](../../content/spaces/he-dcpo/countable-pi-weight.md).
Indeed every nonempty open contains a basic open set with a lower
height threshold and finitely many excluded principal ideals. Taking
the height larger than the threshold and the heights of all excluded
generators avoids every exclusion. Thus the open rays of natural height
suffice.

One [unbounded sequence](../../content/spaces/he-dcpo/results/universal-sequence.md)
converging to every point consists of maximal points of height $n$.
Two of these have no common upper bound, so this particular sequence
fails condition 4.

There is **another sequence satisfying all four conditions**, as
proved in [ScottHeSequence](../../lean/TopologyByExample/Spaces/ScottHeSequence.lean).
Indeed, once we have an irreducible space without a greatest point,
the [construction](#how-a-counterexample-would-give-the-sequence)
uses separability and first countability only to get the countable
list of nonempty opens. A countable $\pi$-base supplies exactly that
list. The maximal points of arbitrarily large height exclude a greatest
point. Hence the construction applies to this space. The argument
below gives the large compact antichains for this same sequence.

## Large compact antichains in the Scott case

[`eventually_large`](../../lean/TopologyByExample/Theorems/ScottCompactAntichains.lean)
gives a necessary condition that uses just local compactness and the Scott
dcpo assumptions. Suppose $(p_i)$ converges to every point and has no
upper bound. For every nonempty open $V$, **all sufficiently late $p_i$
dominate a compact antichain of size at least $\mathfrak c$ inside $V$**.
The antichain may depend on $i$. In fact there is a nonempty open
$W\subseteq V$ such that each $y\in W$ dominates such an antichain in $V$.

The [same proof](../../content/theorems/scott-unbounded-sequence-antichains.md)
gives a [sobriety criterion](../../content/theorems/scott-small-bounded-antichains-imply-sobriety.md)
[`soberSpace_of_small_antichains`](../../lean/TopologyByExample/Theorems/ScottCompactAntichains.lean).
Every locally compact Scott dcpo in which each compact antichain bounded
above has cardinality strictly below $\mathfrak c$ is sober. There is no
bound on the cardinality of the whole space and no first-countability
assumption.

**Proof sketch.** Write $D$ for the points of $V$ that dominate no
such large compact antichain in $V$. Fix $x\in D$ and an open
neighbourhood $U\subseteq V$. Choose compact neighbourhoods $K,L$ of $x$
with $L\subseteq\operatorname{int}K$ and $K\subseteq U$. Choose an open
neighbourhood $O$ of $x$ with $O\ll\operatorname{int}L$.

1. For $s\in O\cap D$ the minimal points $M$ of $K\cap\downarrow s$
   form a compact antichain of size below $\mathfrak c$. Each point of
   $K\cap\downarrow s$ lies above a minimal one, so any open cover of
   $M$ covers that whole compact set. For any sequence in
   $L\cap\downarrow s$ the Scott lower-bound lemma gives a point in
   $\operatorname{int}K$ below infinitely many terms. Some member of $M$
   lies below that point. Apply the
   [compact finite transversal theorem](../../lean/TopologyByExample/Theorems/CompactBlockers.lean)
   to the principal ideals of points of $L\cap\downarrow s$.
   Finitely many members of $M$ suffice to meet them all.
2. The [finite lower cover lemma](../../lean/TopologyByExample/Theorems/CoherentLocalScottBounds.lean)
   supplies finitely many representatives $s\in O\cap D$. Every point of
   $O\cap D$ shares a lower bound in $\operatorname{int}L$ with some
   representative. Taking the finite sets from step 1 for just these
   representatives yields a finite $F\subseteq U\cap D$ with
   $O\cap D\subseteq\uparrow F$. Membership in $D$ passes downwards
   within $V$.
3. If $D$ were dense in $V$, irreducibility would make $D$ dense in the
   whole space and irreducible itself. The finite approximations from
   step 2 give a [dense directed subset](../../lean/TopologyByExample/Theorems/SparseTwin047.lean)
   of $D$. Its supremum in the ambient dcpo would dominate the whole
   space. Thus some nonempty open $W\subseteq V$ misses $D$, as required.
   For the sobriety criterion take $V=D=X$ and use finite approximation
   on the whole space.

## Compact antichains under first countability

### The size condition can hold even with a countable base

In the [Scott powerset example](../../content/spaces/power-nat-scott/results/compact-antichains.md)
take $\mathcal P(\mathbb N)$ ordered by inclusion and
$p_n=\mathbb N\setminus\{n\}$. This is a second-countable locally compact
Scott dcpo. The $p_n$ are incomparable and converge to every point. Indeed,
every nonempty open $V$ contains the upper cone of some finite $F$.
For $n$ above all members of $F$, form subsets of $p_n$ by keeping all
numbers below $n$ and choosing exactly one member of each pair

$$
\{n+1+2k,n+2+2k\},\qquad k\in\mathbb N.
$$

These subsets contain $F$, are pairwise incomparable and form a compact
family of cardinality $\mathfrak c$. The map from binary sequences making
the choices is continuous because each finite membership condition
depends on only finitely many choices. Each bit can be read by an open
membership test for either value. Thus we have an
[embedding of Cantor space](../../lean/TopologyByExample/Spaces/PowerNatScottAntichains.lean)
for each $n$, fixed independently of $V$. Every nonempty open set
eventually contains the entire image.
**The sequence has an upper bound**, namely $\mathbb N$.

### What first countability does imply

In any first-countable space a compact antichain is $T_1$. It is
[countable or has size exactly $\mathfrak c$](../../content/theorems/compact-antichain-dichotomy.md).
In the uncountable case a relatively closed subset maps onto
Cantor space. The lower bound comes from the same ranks as in the
finite transversal argument. Each ranked closed set is countable
because a finite set of points is a $G_\delta$. An unranked set
splits in two, and iteration gives the surjection.

In a first-countable locally compact Scott dcpo we can say more
about the location of these antichains.

* An uncountable compact antichain $K\subseteq V$ for $V$ open
  gives a [Cantor copy in $V\cap\overline K$](../../content/theorems/scott-cantor-antichain-closure.md).
  This keeps any upper bound. Restrict the surjection to a minimal
  closed domain, then take its closure in the dcpo. Every nonempty
  open set in that closure contains two disjoint nonempty opens.
  The [binary version of the increasing sequence argument](../../content/theorems/first-countable-locally-compact-scott-cantor.md)
  produces the embedding and a common predecessor in $V$.
* The [criterion below a point](../../content/theorems/scott-local-compact-antichains.md)
  is exact. There is such an antichain in $V\cap\downarrow p$
  if and only if some closed subset of $\downarrow p$ meets $V$
  and has no nonempty relatively open subset with a greatest point.
* Suppose every nonempty open $V$ contains an uncountable compact
  antichain below each sufficiently late $p_i$. Then $(p_i)$
  converges to every point and the space has a greatest point.
  A decreasing neighbourhood base there gives
  [one choice for all open sets](../../content/theorems/scott-uniform-cantor-antichains.md).
  We can choose pairwise disjoint Cantor antichains $C_i$ avoiding
  all the $p_j$ and points $a_i$ converging to every point with
  $a_i\le c\le p_i$ for every $c\in C_i$ on a tail. Thus even the
  common predecessors eventually belong to $V$.

### Exempting just the greatest point

The [bounded example](../../content/theorems/scott-bounded-sequence-antichains.md)
is a compact first-countable locally compact Scott dcpo in which
conditions 1, 2 and 4 hold and every point except the greatest
satisfies condition 3. The [formal proof](../../lean/TopologyByExample/Spaces/ScottBoundedSequence.lean)
gives a fixed compact antichain $A_i\subseteq\downarrow p_i$ of
cardinality $\mathfrak c$ for each $i$. Every nonempty open set
contains all the $A_i$ from some index onwards.

Four features of the example address the stronger restrictions
considered below.

* No countable family of opens can distinguish all ordered pairs
  of different points of $A_i$. This follows by mapping the
  [double arrow](../../content/spaces/double-arrow/index.md)
  continuously and injectively into $A_i$.
* There is a countable subset which is not a relative $G_\delta$.
  Take in the double arrow the full preimage of a countable dense
  subset of the unit interval, then use the same injection.
* One injective sequence in $A_i$ converges to **every point** of
  $A_i$, giving $\mathfrak c$ distinct limits outside its range.
  The threshold for containment in an open set therefore works
  simultaneously for every finite number of limits.
* Each $A_i$ [contains no Cantor copy](../../content/theorems/scott-antichains-without-cantor-copies.md).
  Every continuous map from a second-countable space into $A_i$
  has countable image. Thus passage to the closure above can be
  necessary.

The examples separate the order condition on upper bounds from
the topology of the antichains below the terms. The contradiction
in the original problem comes from the impossibility of avoiding
a greatest point.

### Dropping one hypothesis

The [four examples](../../content/theorems/scott-sequence-hypotheses.md)
in [`ScottSequenceExamples`](../../lean/TopologyByExample/Spaces/ScottSequenceExamples.lean)
each satisfy conditions 1–4 with no exceptions, with the same three
features of their compact antichains. The [product argument](../../lean/TopologyByExample/Theorems/ScottSequenceProducts.lean)
pairs the bounded example with a second factor supplying a sequence
$(q_i)$ converging to every point with a common lower bound, upper
bounds for all finite sets of terms, and no upper bound for the whole
sequence. The new antichains are $A_i\times\{q_i\}$.

| Hypothesis omitted | Second factor |
| --- | --- |
| First countability | [He's dcpo](../../content/spaces/he-dcpo/index.md), retaining a countable $\pi$-base |
| Local compactness | [Trees with nested supports](../../content/spaces/support-scott/results/unbounded-sequence.md) |
| The Scott topology | [The tail example](#why-the-scott-hypothesis-matters) |
| Directed completeness | [The natural numbers with the upper-set topology](../../content/spaces/nat-upper-alexandrov/index.md) |

In the [support trees](../../lean/TopologyByExample/Spaces/SupportScottSequence.lean)
the usual sequence of maximal points would fail the finite upper
bound requirement. Choose trees approximating those points whose
supports contain tails of the sequence. Now any finite family of
trees has a common upper bound in the intersection of these tails.

### Earlier conditional obstructions

The following arguments preceded the sobriety proof. They start
with a hypothetical unbounded universal sequence under all four
hypotheses. The bounded example above realises the conclusions
about countable order tests, simultaneous limits and countable
subsets. The later argument about ranks also requires a rank
function, which cannot exist in the presence of a greatest point.

For an antichain $A$, a countable family of opens tests the order if
for every **ordered** pair of distinct points $x,y\in A$ some member
contains $x$ and misses $y$. A countable base for $A$ gives such tests.

[`eventually_obstruction`](../../lean/TopologyByExample/Wip/ScottAntichainObstruction.lean)
proves that in a first-countable locally compact Scott dcpo, if $(p_i)$
converges to every point and has no upper bound, then for every nonempty
open $V$ and all sufficiently late $i$ there is a compact antichain

$$
A\subseteq V\cap\downarrow p_i,\qquad |A|\ge\mathfrak c,
$$

**on which no countable family of opens tests the order**. In particular
the same $A$ is first-countable and fails to be second-countable.
The theorem `Antichains.soberSpace` gives the corresponding criterion.
A first-countable locally compact Scott dcpo is sober if every bounded
compact antichain of size at least $\mathfrak c$ admits such tests.

### Proof of the stronger obstruction

Assume the points $c$ for which all large compact antichains in
$V\cap\downarrow c$ admit countable tests are dense in $V$. Use local
bases at the $p_i$ to list countably many nonempty opens with empty
intersection. A point in all of them would dominate every $p_i$.
By local compactness and universal convergence we may choose compact
sets $K_i$ with nonempty interiors inside $V$, each contained in the
corresponding listed open, with $K_{i+1}\subseteq\operatorname{int}K_i$.
Choose a point $c_i$ as above in each interior. Work in
$D=\bigcup_m\downarrow c_m$.

1. **Compare two layers.** Fix $i\le j$ and $m$. Let $P,Q$ be the
   minimal points of $K_i,K_j$, respectively, restricted to
   $\downarrow c_m$. Each is a compact antichain. If $P$ is large,
   cut out compact pieces $C$ by deleting finite unions of its tests.
   If $x\in P$, $y\in Q$ and $x\nleq y$, some such $C$ contains $x$
   and misses $\downarrow y$. Indeed, finitely many tests missing $x$
   cover $P\cap\downarrow y$. If $C$ is large, then
   $C\cup(Q\setminus\uparrow C)$ is a large compact antichain. It is
   compact because any open cover of it also covers $C\cup Q$. Its
   tests distinguish $x$ from $y$. The
   [comparison lemma](../../lean/TopologyByExample/Wip/ScottAntichainTests.lean)
   leaves as exceptions the small pieces, or all of $P$ when $P$ is
   small. Their union over countably many pieces, later layers and
   bounds still has size below $\mathfrak c$ by König's theorem.
   Complements of the principal ideals handle comparisons where only
   the target lies below the chosen bound.
2. **Retain finitely many exceptions.** Consider the points of
   $K_{i+2}\cap D$ above no nonexceptional minimal point of $K_i$ in
   $D$. The finite lower cover lemma gives finitely many representatives
   in this set, sharing lower bounds in $\operatorname{int}K_{i+1}$.
   Below each representative the minimal points of $K_i$ form a compact
   set consisting entirely of exceptions. The finite transversal argument
   above gives finitely many of them covering the required points by
   their upper cones. **First countability** provides local bases at
   these retained exceptions. Adding them to the list of tests detects
   all remaining comparisons out of the
   [selected points](../../lean/TopologyByExample/Wip/ScottAntichainLayers.lean).
3. **Take compatible limits.** The selected points in layer $i$ cover
   $K_{i+2}\cap D$ by upper cones. The rank induction can therefore
   start its subsequences two layers later. In each column of the finite
   chains, stabilise the truth value of every test together with a
   complementary open set missed by the entry. Within the compact
   antichain of minimal points this last condition is closed. The
   complements can be chosen to force positive test values, retain
   membership in $D$ and avoid each discarded piece unless the limit
   is a retained exception. This uses the finite covers by tests from
   step 1, or the singleton of a retained exception. Cluster points
   then have exactly the stabilised test values. The comparison tests
   make them directed, and their supremum lies in all the listed opens,
   a contradiction.

Consequently some nonempty open subset of $V$ consists entirely of
upper bounds of the required antichains. Universal convergence puts a
tail of the sequence in that subset.

## Several limits on the same antichain

Fix a positive integer $N$. The theorem
[`eventually_many_limits`](../../lean/TopologyByExample/Wip/ScottManyLimits.lean)
gives the following further restriction. In any nonempty open $V$,
each sufficiently late $p_i$ dominates a compact antichain $A\subseteq V$
with **all three** properties.

* $|A|\ge\mathfrak c$.
* No countable family of opens tests the order on $A$.
* There is an injective sequence in $A$ converging to $N$ distinct
  members of $A$ outside its range.

The threshold for $i$ may depend on both $N$ and $V$. In particular,
for $N=2$ the antichain cannot be Hausdorff. By
`soberSpace_of_bounded_limits`, a uniform finite bound on the number of
such limits on the large bounded compact antichains without tests
suffices for sobriety. The case of Hausdorff antichains is
`soberSpace_of_hausdorff`.

### Proof

Let $B$ consist of the points that do not dominate any such antichain
in $V$. This is a lower set. If every nonempty open subset of $V$ meets
$B$, irreducibility makes $B$ dense in the whole space. We derive a
contradiction in four steps.

1. **Avoid countable families of upper cones.** Use
   [`exists_pool`](../../lean/TopologyByExample/Wip/ScottAvoidCones.lean)
   to obtain a dense lower set $D$ such that each finite subset of $D$
   has an upper bound in $B$. Indeed, take the union of the increasing
   lower-bound sets of the grid constructed in $B$, using the countable
   list of nonempty opens cofinal in all nonempty opens.

   Choose a maximal family $I$ of upper sets closed under finite unions
   for which $D\setminus H$ is dense for every $H\in I$. Let
   $G=\{x\in D:\uparrow x\notin I\}$. If $G\setminus H$ were dense
   for each $H\in I$, then $G$ would be directed. Indeed, each
   $x\in G$ has its upper cone covering $D$ on a nonempty open set
   except for one member of $I$, by maximality. Intersect two such
   opens and choose a point of $G$ avoiding both exceptions. The
   supremum of the dense directed set $G$ would be greatest.

   Thus there are $H\in I$ and a nonempty open $O\subseteq V$
   with $G\cap O\subseteq H$. For any finite $F\subseteq O$,
   $D\setminus\uparrow F$ is dense. Points in $F\cap G$ have their
   upper cones in $H$, those in $F\cap(D\setminus G)$ have upper
   cones belonging to $I$, and those outside $D$ have upper cones
   disjoint from $D$. For countable $F$ avoid successive finite
   prefixes inside a smaller open set way below the target open.
   A Scott lower bound of infinitely many of the chosen points
   avoids the entire family. This proves `avoid_cones`.
2. **Make the sets of limits increase.** Choose compact layers $K_i$
   in $O$ with nonempty interiors, $K_{i+1}\subseteq\operatorname{int}K_i$,
   eventually inside each nonempty open. By finite lower covers there
   is a finite $T_i\subseteq K_{i+1}\cap D$ such that every point of
   $K_{i+1}\cap D$ shares a lower bound in $\operatorname{int}K_i$
   with some member of $T_i$. The minimal points of $K_i$ lying
   below some member of $T_i$ form a compact antichain $M_i\subseteq D$.
   Every point of $K_{i+1}\cap D$ dominates some member of $M_i$.

   Index finite rows by a natural number $m$ and a finite set $F$
   of points, ordered by increasing $m$ and inclusion of $F$. Choose
   a point in $K_{m+1}\cap D$ avoiding $\uparrow(F\cap O)$ and work
   backwards below it to fill an increasing row with entries in
   $M_0,\ldots,M_m$. Take one ultrafilter containing all tails of
   this index set. The sets $L_i$ of all limits of the columns along
   this ultrafilter increase, since every open set is upper. Compactness
   gives $L_i\cap M_i\ne\varnothing$. Each column avoids the upper
   cone of each fixed point of $O$ on a member of the ultrafilter.
3. **Select a sequence.** In $\bigcup_i L_i$ choose incomparable points
   $q_j$ in progressively deeper layers by the same argument as for
   incompatible lower bounds. A sufficiently late column has the
   first $N$ of them as limits, and its antichain $M_i$ misses their
   principal ideals. This is
   [`limit_columns`](../../lean/TopologyByExample/Wip/ScottLimitColumns.lean).
   At each step choose a point of $M_i$ in the current basic neighbourhood
   of each limit, avoiding the upper cones of those limits and all
   earlier choices. First countability gives simultaneous convergence.
   Together with the $N$ limits this gives a countable compact antichain
   $C\subseteq O$ contained in $\bigcup_{t\in T_i}\downarrow t$,
   since the latter set is closed.
4. **Combine the two antichains.** Choose $b\in B$ bounding $T_i$.
   The open set $V\setminus\downarrow b$ is nonempty. By the earlier
   obstruction theorem some nonempty open subset consists of bounds
   of large compact antichains without tests in this open set. Choose
   $z\in D$ there avoiding $\uparrow C$ by step 1, and take such an
   antichain below $z$. Its points are incomparable with every member
   of $C$ in both directions. The union is compact and has all three
   properties. But $T_i\cup\{z\}$ has a bound in $B$, a contradiction.

## Keeping a family with no isolated points

The [branching lemma](../../lean/TopologyByExample/Theorems/ScottBranching.lean)
strengthens the common lower bound argument. Let $K$ be compact inside
an open $U$ in a locally compact Scott space. If $D$ is a nonempty
subspace without isolated points of a first-countable $T_1$ space,
then **every** function $f:D\to K$ admits a nonempty countable
$A\subseteq D$ without isolated points such that $f(A)$ has a common
lower bound in $U$. No continuity of $f$ is needed. In particular one
can use the inclusion of a crowded subspace of a first-countable
antichain in $K$.

Here is the more general argument behind `select_countable`. At each
index $i$ take decreasing nonempty sets $R_n(i)$ of possible successors.
Require that if $j\in R_n(i)$ then some $R_m(j)$ is contained in
$R_n(i)$. We seek a nonempty countable set $A$ that meets every
$R_n(i)$ for $i\in A$ and whose labels $p_i\in K$ share a lower bound
in $U$. One can first restrict to countably many indices by closing
a starting index under one choice per requirement. For the application
to $D$, take a decreasing open local base at each point and remove
the point from each member. These punctured neighbourhoods are open
in $D$, giving the refinement property.

For a fixed $x$, call $i$ a survivor at rank $\alpha$ if $x\le p_i$
and for every $\beta<\alpha$ and every $n$ some $j\in R_n(i)$
survives at $\beta$ for the same $x$. By induction, for every countable
$\alpha$ and every $R_n(i)$, there is a survivor in $R_n(i)$ for
some $x\in U$. The case $\alpha=0$ is immediate. Otherwise choose
compact $T,L$ with

$$
K\subseteq\operatorname{int}T,\qquad
T\subseteq\operatorname{int}L,\qquad L\subseteq U.
$$

1. Suppose an index $a$ admits the following choices at every
   $\beta<\alpha$ and $m$. Some $b\in R_m(a)$ survives at $\beta$
   for $z\in T$, and $p_a,z$ share a lower bound $w\in L$.
   Take these choices along increasing $m$ and nondecreasing ranks
   cofinal below $\alpha$. The Scott lower bound lemma gives
   $x\in U$ below infinitely many of the $w$. Survival passes to
   lower bounds and to smaller ranks, so $a$ survives at $\alpha$
   for $x$.
2. If every $a\in R_n(i)$ failed this condition, record a failed
   rank and requirement for each. Choose successively indices $a_k$
   in $R_n(i)$ and witnesses $z_k\in T$ for ranks at least all the
   previously recorded ranks. This is possible by induction applied
   to $\operatorname{int}T$. At each step refine the current set of
   choices inside the failed requirement. If $k<l$ and $z_k,z_l$
   shared a lower bound in $L$, this would meet the requirement
   recorded at $a_k$, since $z_k\le p_{a_k}$. The Scott lower bound
   lemma gives just such a pair.

Finally choose a compact neighbourhood $P$ of $K$ inside $U$.
There are countably many finite sets of indices. Taking a countable
ordinal above one failed rank for each set that ever fails, we get a
single rank at which every finite set surviving together for some
$x\in P$ can survive together at all countable ranks, with $x$ allowed
to vary. Start with a singleton at this rank, using the induction
inside $\operatorname{int}P$. At step $n$, use the next higher rank to
adjoin one successor in $R_n(i)$ for every index retained so far.
The resulting finite set again survives at the chosen rank. The
union meets every requirement, and compactness of $P$ gives a
point in all the closed sets $\downarrow p_i$ for the retained indices.

## Which sets can be countable intersections of opens?

There are two further restrictions on compact antichains in the
unbounded case.

1. For every nonempty open $V$, [all sufficiently late terms](../../lean/TopologyByExample/Wip/ScottAntichainSelections.lean)
   bound a compact antichain in $V$ containing a countable subset
   that is not a relative $G_\delta$. Each singleton is a relative
   $G_\delta$ by first countability and the $T_1$ property of an
   antichain.
2. Consider any ordinal rank $r$ nonincreasing up the order, such
   that for each $x$ some nonempty open $U$ satisfies
   $r(y)<r(x)$ whenever $y\in U$ and $x\le y$.
   [Such ranks exist](../../lean/TopologyByExample/Wip/ScottRankCuts.lean).
   For **every** such rank and every nonempty open $V$ there is a
   bounded compact antichain $K\subseteq V$ and a nonempty countable
   $S\subseteq K$ on which the ranks have no largest value, such that
   for $\lambda=\sup_{s\in S}r(s)$,

   $$
   \{x\in K:r(x)\ge\lambda\}
   $$

   **is not a countable union of relatively closed sets**. In
   particular, an example built with ordinal ranks cannot make
   every such set a countable union of closed sets. This statement
   concerns a limit of a countable sequence of ranks. The limit
   ordinal itself need not be countable.

### Selecting points inside compact sets

Both proofs use a family $(D_i)_{i\in X}$ of lower sets for which
every countable intersection is dense. The
[antichain selection theorem](../../lean/TopologyByExample/Wip/ScottAntichainSelections.lean)
gives a bounded compact antichain $K$ in any prescribed nonempty open,
and a countable nonempty $S\subseteq K$ such that

$$
S\subseteq G,\quad G\text{ a relative }G_\delta\text{ in }K
\quad\Longrightarrow\quad G\cap\bigcap_{s\in S}D_s\ne\varnothing .
$$

Also $S\cap D_s\ne\varnothing$ for each $s\in S$. The upper bound
can itself be required to belong to any prescribed countable
intersection of the $D_i$.

Start with a compact neighbourhood $L$ inside the given open set.
Inside its interior choose nonempty compact sets $L_n$ with
$L_n\subseteq\operatorname{int}L_{n+1}$. Let $W$ be their union,
which is open. Call $y\in W$ good if $W\cap\downarrow y$ meets
every countable intersection of the $D_i$. The
[refinement lemma](../../lean/TopologyByExample/Theorems/ScottDenseLower.lean)
shows that the good points form a nonempty set $Y$, and that the
predecessor of a good point witnessing any countable list can itself
be chosen good. Indeed, the bad points in $L_n$ admit finitely many
representatives among them for sharing lower bounds in $W$. Combine
the countable lists missed by these representatives, over all $n$.
Every point of $W$ satisfying the combined list is good, since the
requirements pass to lower bounds. Add this list to the one to be met.

Take $y\in Y$. The minimal points of $L$ below $y$ form a compact
antichain $K$ covering $Y\cap\downarrow y$ by upper cones. Work
with relatively closed pieces $P$ of $K$ covering
$Y\cap\downarrow z$ for some $z\in Y$. Each such $P$ contains a
point $a$ for which every open neighbourhood contains a further
piece. Otherwise take a finite cover by neighbourhoods which contain
no further piece and delete them in order. If the first loss of
coverage occurs at $w\in Y\cap\downarrow z$, the surviving piece
just before deletion, intersected with $\downarrow w$, lies in the
neighbourhood being deleted and covers $Y\cap\downarrow w$.
This contradicts the choice of neighbourhood. Any further piece
can also be restricted inside a specified $D_i$ by refining its
witness in $Y$.

Choose one such $a$ per piece and a decreasing open local base there.
[Starting with $K$](../../lean/TopologyByExample/Wip/ScottDenseSelection.lean),
close under one choice of subpiece for each basic neighbourhood and
each requirement indexed by the chosen point of another piece already
present. This gives countably many pieces, with chosen points $S$.
Given $G$ as above, successively restrict the pieces inside the opens
defining $G$ and inside the sets $D_s$ for $s\in S$. Compactness
gives a common point.

The theorem `select_dense` also allows an arbitrary labelling of $S$
in a compact subset of an open set. The branching lemma gives a
nonempty $S'\subseteq S$ whose labels share a lower bound in the
open set. The displayed implication still holds with $S'$ on the
left and the **original** list of requirements on the right.
Indeed at each piece use as successors the subpieces inside the
current basic neighbourhood satisfying an initial segment of that list.

### Applying the selection

For the first restriction suppose the points $B$ that fail to bound
the required antichain in $V$ are dense. This set is lower. Find an
open $O$ as in `avoid_cones` for $B$. Put $D_i=B\setminus\uparrow i$
for $i\in O$ and $D_i=B$ otherwise. Use the selection theorem inside
$V\cap O$, asking also that the bound belong to $B$. If $S$ were
a relative $G_\delta$, using $G=S$ would produce a member of $S$
outside its own upper cone. Thus the supposed failure is impossible
on a dense set, giving the tail assertion.

For existence of a rank take decreasing nonempty opens $U_n$ with
empty intersection. Order points by moving from $x$ to an extension
$y$ lying in some $U_n$ missed by $x$. An infinite sequence of
such moves would eventually enter each $U_n$ and its directed
supremum would lie in all of them. The well-founded rank for these
moves has the required properties.

For any rank as in the second restriction, some nonempty open
$O\subseteq V$ consists of $x$ for which $\{y:r(y)>r(x)\}$ is
dense. Otherwise take the least rank $\alpha$ of an exception and a
nonempty open set on which all ranks are at most $\alpha$. Inside
its intersection with $V$, choose exceptions in compact layers
eventually contained in each nonempty open set. All the chosen
points have rank $\alpha$. The Scott lower bound of infinitely
many of them in the rank-bounded open set must have strictly
larger rank, a contradiction.

Use $D_i=\{y:r(y)>r(i)\}$ for $i\in O$ and $D_i=X$ otherwise.
For a finite intersection only the largest required rank matters.
For a countable intersection use the Scott lower bound of infinitely
many witnesses for finite prefixes inside a compact neighbourhood.
The selection theorem in $O$ now applies. Each rank on $S$ is
exceeded by another rank on $S$. Hence $S$ lies in the strict
sublevel set at $\lambda$, while $\bigcap_{s\in S}D_s$ misses that
sublevel set. It cannot be a relative $G_\delta$.

## How the choices fit together

Taking lower bounds independently in adjacent columns loses the
comparison between them. A single countable list of tests would
control all the limits in a column. First countability gives us a
list only once we have a point. The solution is to finish choosing
$x_i$ while keeping enough choices for the next column that **after**
we know $x_i$ we can impose all its neighbourhood conditions.

* We keep a [compact set with a specified bound](../../lean/TopologyByExample/Theorems/FirstCountableScottPieces.lean)
  in $G_i$. Inside an auxiliary open set $W$, each predecessor of the
  bound has a predecessor in the compact set. This allows us to lower
  the bound in $W$ and restrict to a nonempty relatively closed subset.
  A [maximal family of upper sets](../../lean/TopologyByExample/Theorems/FirstCountableScottWindows.lean)
  lets us start the next compact set inside $G_{i+1}$ with all its points
  sharing a lower bound in $W$ with the current bound, point by point.
* In each compact set we mark a point around which the set can be
  refined. We require that if a predecessor in the preceding open
  set is specified, the refinement can preserve compatibility with
  that predecessor even after further restrictions. The
  [branching lemma](../../content/theorems/scott-branching-lower-bound.md)
  supplies a common predecessor $c$ for an entire family of possible
  marks. Taking refinements inside successive neighbourhoods of $c$
  gives a [mark satisfying all the requirements](../../lean/TopologyByExample/Theorems/FirstCountableScottAnchors.lean).
* [Finite trees](../../lean/TopologyByExample/Theorems/FirstCountableScottTrees.lean)
  record the choices already made. A refinement retains every child
  and adds a refinement of each. Process them one at a time, lowering
  the parent's bound each time so it stays below every child's mark.
  The parent's mark can be chosen last, since it was prepared for
  these restrictions.
* Take $x_i$ in the intersection of the successive root sets.
  It lies below all the child marks. Every child is retained forever,
  so the family of children still admits arbitrarily fine refinements.
  At step $j$ in the next column insist that the new compact set lie
  in the $j$th basic neighbourhood of $x_i$. This is possible at every
  mark. The next intersection then gives $x_{i+1}\ge x_i$.

The full [proof](../../content/theorems/first-countable-locally-compact-scott-chains.md)
and its [formalisation](../../lean/TopologyByExample/Theorems/FirstCountableScottSobriety.lean)
use directed completeness only after constructing the increasing sequence.

## Verification

To check the proofs from `lean/`, run

```sh
lake build --wfail TopologyByExample.OpenProblems.Resolved.FirstCountableScottProfiles \
  TopologyByExample.Spaces.PowerNatScottAntichains TopologyByExample.Spaces.ScottTailModel \
  TopologyByExample.Spaces.ScottSequenceExamples \
  TopologyByExample.Spaces.ScottLayerCantor \
  TopologyByExample.Theorems.ScottUniformAntichains \
  TopologyByExample.Theorems.ScottLocalAntichains \
  TopologyByExample.Theorems.FirstCountableScottOrder \
  TopologyByExample.Wip.Scott6120 TopologyByExample.Wip.ScottManyLimits \
  TopologyByExample.Wip.ScottRankCuts
for module in Theorems.ScottBranching Theorems.ScottDenseLower \
  Theorems.FirstCountableScottPieces Theorems.FirstCountableScottWindows \
  Theorems.FirstCountableScottAnchors Theorems.FirstCountableScottTrees \
  Theorems.FirstCountableScottSobriety OpenProblems.Resolved.FirstCountableScottProfiles \
  Theorems.FirstCountableScottOrder \
  Theorems.FirstCountableScottSplitting Theorems.FirstCountableScottCantor \
  Theorems.CompactAntichainSize Theorems.ScottCantorAntichains Theorems.ScottLocalAntichains \
  Theorems.DisjointCantorCopies Theorems.ScottUniformAntichains \
  Spaces.DoubleArrowCantor Spaces.ScottLayerCantor \
  Theorems.ScottSequenceConditions Theorems.ScottSequenceProducts Theorems.ScottLowerBounds \
  Theorems.ScottPrincipalIdeals Theorems.ScottUniversalSequence \
  Theorems.ScottCompactAntichains Spaces.PowerNatScottAntichains \
  Spaces.HeHeight Spaces.ScottHeSequence Spaces.ScottTailModel \
  Spaces.ScottPrefixMarkers Spaces.ScottSplitChains Spaces.ScottBoundedSequence \
  Spaces.SupportScottSequence Spaces.ScottSequenceExamples \
  Wip.Scott6120 Wip.ScottAntichainTests Wip.ScottAntichainLayers \
  Wip.ScottAntichainObstruction Wip.ScottAvoidCones Wip.ScottLimitColumns \
  Wip.ScottManyLimits Wip.ScottDenseSelection Wip.ScottAntichainSelections Wip.ScottRankCuts
do
  LEAN_NUM_THREADS=2 lake lint -- --no-build "TopologyByExample.$module" || exit 1
done
```

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
