# Three catalogue questions about ideals

The first part gives an application of Mathias's analytic partition theorem.
The second gives a general join construction under CH. The last part explains
how the parametrised product theorem strengthens what one can demand of the
two factors. These distinctions matter for interpreting the results.

## TBE-OP-1320 and the Borel-family test

**Checked in Lean.** [IdealApplications.lean](../../lean/TopologyByExample/OpenProblems/Resolved/IdealApplications.lean)
proves the catalogue statement by combining
[SelectiveBorelTest.lean](../../lean/TopologyByExample/Theorems/IdealForcing/SelectiveBorelTest.lean) with
[NonselectivePPoint.lean](../../lean/TopologyByExample/Theorems/IdealForcing/NonselectivePPoint.lean).

The catalogue tests a free ultrafilter $U$ against a Borel map
$f:B\to 2^\omega$ from a positive Borel set, subject to the assumption that
$f(x)\in U$ for *every* $x\in B$. It asks for $A\in U$ such that
$A\subseteq^* f(x)$ for a positive set of $x$.

If $U$ is selective, one can use the entire domain. The family
$$
\mathcal D=\{Y\subseteq\omega:\exists x\in B,\ Y\cap f(x)=\varnothing\}
$$
is analytic, by projection of a Borel relation. By Mathias's theorem, some
$A\in U$ has every infinite subset in $\mathcal D$ or none. The first
alternative is impossible since $A$ meets every $f(x)$. Thus every
$A\setminus f(x)$ is finite. This argument uses no property of the ideal.

For the meagre ideal on Cantor space the converse holds. Suppose $U$ is
nonselective. Choose $b:\omega\to\omega$ constant on no member of $U$
and injective on no member of $U$. At $x\in 2^\omega$ delete from each
fibre of $b$ the first index $n$ with $x(n)=1$, if there is one.
Let $f(x)$ be the set remaining. This is continuous. The deleted set is
a partial selector, so $f(x)\in U$.

Every $A\in U$ meets infinitely many fibres. For each $k$ the set of $x$
for which some $n\in A$ above $k$ is deleted is dense open. In any given
cylinder choose a new fibre meeting $A$, choose the desired $n$ there,
set all earlier bits in the fibre to zero and the bit at $n$ to one.
Consequently $A\subseteq^* f(x)$ holds only on a meagre set.

The meagre ideal has a countable dense set of conditions given by basic
open sets, modulo the ideal. It is proper in the precise closure-operation
form of the catalogue. Under CH, a nonselective P-point exists. To see
this, work on $\omega\times\omega$ and call a set wide when it has
arbitrarily large finite subsets in single rows of arbitrarily high index.
Some piece of any finite partition of a wide set is wide. Countable decreasing
chains of wide sets modulo finite differences have wide
pseudointersections, by taking increasingly large finite witnesses from
finite intersections. Along $\omega_1$ decide all subsets by a tower
of wide sets decreasing modulo finite differences. The generated free ultrafilter is a P-point by
regularity of $\omega_1$. The row index is neither constant nor injective
on any member.

### What preservation requires

[Preservation.lean](../../lean/TopologyByExample/Theorems/IdealForcing/Preservation.lean) checks the implication from
the pair test to the subset test, the implication to the weaker test for
the meagre ideal, and the obstruction from the identity map below.

In [*Forcing Idealized*](https://doi.org/10.1017/CBO9780511542732.007),
Question 7.2.2 (printed p. 304) asks about preservation by a definable
proper forcing. A ground-model ultrafilter must generate an ultrafilter in
the extension. Thus given an **arbitrary** name for a subset of $\omega$,
one must be able to strengthen any starting condition so that a single
$A\in U$ is contained in that subset or disjoint from it. For a Ramsey
ultrafilter one asks for homogeneous sets for names for colourings of
pairs. The same $A$ and colour must work throughout the refinement.
The pair test implies the subset test by colouring a pair according to
its smaller element. For a map with all its values in $U$, disjointness
is impossible. This gives the weaker test.

The distinction is already visible with the identity map of $2^\omega$.
For every infinite $A$, both sets of reals constant with a prescribed bit
on $A$ are closed nowhere dense. Any cylinder leaves a fresh coordinate
of $A$ free. Thus the meagre ideal fails the subset test for *every* free
ultrafilter, including the selective ones.

The follow-up [TBE-OP-11739](../../lean/TopologyByExample/OpenProblems/IdealPreservation.lean)
uses the Borel reading of names (Proposition 2.3.1, p. 29) and the Ramsey
condition of §3.4. For a Borel name for a colouring, the countably many
exceptional sets indexed by pairs from $A$ can be removed together once a
condition forces homogeneity. Total Borel maps suffice by extending off
the starting Borel set. For definiteness the problem takes “definable” to
mean $\boldsymbol{\Pi}^1_1$ on $\boldsymbol{\Sigma}^1_1$ in the sense of
Definition 2.1.21 and includes all singletons in the ideal.

This is a formalisation target. Zapletal's [*Preserving P-points in
definable forcing*](https://doi.org/10.4064/fm204-2-4), Proposition 5.2
and the discussion on pp. 152–153, give the relevant separation under CH.
A forcing adding a bounded eventually different real destroys some
P-point. For the Ramsey side, Theorem 3.4.1 of the book reduces the task
to properness, bounding and adding no splitting real for ideals of the
stated complexity. In that case the theorem requires no large cardinal
hypothesis.

### A route to the follow-up

The following is an informal outline. In the finite-branching example
of §4.4.3 take $X=\prod_n\{0,\ldots,n+1\}$ with the usual product tree
$T$. A nonempty pruned subtree is *fat* if its numbers of successors tend to
infinity uniformly with the level. Deleting at each sufficiently late
node the one successor matching a prescribed ground-model function,
if present, leaves a fat tree. Thus the generic branch is bounded by
$n\mapsto n+1$ and eventually different from each ground-model function.

Here is the precise covering convention needed in that argument. Use the
cylinders $[s]$ for nonempty strings, giving them diameter $2^{1-|s|}$.
For a family $b$ of cylinders take
$$
w(b)=\sup_{t\in T}\big|\{s\in\operatorname{succ}_T(t):[s]\in b\}\big|.
$$
Count the chosen children **jointly at each parent**. Each count is a
continuous finite-coordinate function, so the weight is lower
semicontinuous, monotone and subadditive. There are only finitely many
cylinders of diameter above any fixed positive threshold. Call a set
of *finite mass* if it admits covers of bounded weight at arbitrarily
small scales, with one bound for all scales. Use the $\sigma$-ideal
generated by the sets of finite mass. A finite-mass set has a
$G_\delta$ hull of finite mass by intersecting the open unions of a
sequence of uniformly bounded covers at scales tending to zero. Thus
the ideal is Borel-generated, and it contains every singleton by
weight-one covers.

The grouping is important in reading p. 189. Taking the supremum of the
sizes of separately listed groups of siblings, with no aggregation at a
parent, permits all pairs of children at one fine level as a cover of
weight at most two. This would make the whole space small. A single
bounded set of forbidden successors per parent, as in the game argument
on pp. 190–191, gives precisely the grouped convention above.

With this convention a fat tree is positive. For a countable list of
finite-mass sets and bounds $m_i$, choose increasing levels $l_i$ beyond
which every node in the tree has more than $\sum_{j\le i}m_j$ successors.
Cover the $i$-th set at weight at most $m_i$ using only cylinders whose
parents have length at least $l_i$. At each node avoid all selected
children. The resulting branch misses the entire list. The full tree is fat, so the ideal is proper.

For the converse on analytic sets use the game of Proposition 4.4.14
and Claim 4.4.15 with a closed set witnessing analyticity. Player I
builds a branch one successor at a time. At some rounds I also raises
a counter by one and gives the next digit of a witness. After each
move Player II forbids at most the current counter's worth of children.
The next move of I must avoid them. The counter starts at zero and I
wins by sending it to infinity and producing a branch and witness in
the closed set. This is a Borel game.

To see why positivity excludes a winning strategy for II, fix any
strategy for II. Given a finite play $p$ against it and a prospective
next witness digit $n$, consider a schedule with just one further
increase, at a chosen late round $l$, giving digit $n$. For each node at
or after that round there is at most one continuation of $p$ following
its branch and this schedule up to the node. Collect all the cylinders
forbidden there by the strategy. Their union $U_{p,n,l}$ has a cover
of weight at most the counter at $p$ plus one, with diameters tending
uniformly to zero as $l$ increases. Hence
$\bigcup_m\bigcap_{l\ge m}U_{p,n,l}$ is in the ideal, using only $l$
after $p$. Avoid these exceptional sets for all $p,n$ by choosing a
branch in the positive analytic set, and fix a witness for it. At the
start it is safe to follow the branch with counter zero. Whenever it
is safe to continue without any more increases, choose $l$ late enough
that the branch misses $U_{p,n,l}$ for the next witness digit $n$.
This allows that increase while preserving the same safety condition.
Iteration defeats the strategy.

Borel determinacy now gives I a winning strategy. Against it the
opponent has only finitely many
legal moves at each stage. The space of plays is compact and the counter
reaches each prescribed value uniformly. The projected tree is fat.
Indeed whenever the counter has reached $k$, there must be more than
$k$ possible next successors, or II could forbid all of them. The plays
also give a compact set of branches with their witnesses in the closed
set. The map from plays to branches and witnesses is continuous, since
each witness digit is given within a uniformly bounded number of moves.
Compactness makes the projection the whole body of the projected tree.
Conversely any such compact set projecting onto a fat tree body certifies
positivity. Given an analytic family $E\subseteq 2^\omega\times X$ with
a single joint closed witness, these compact sets and trees for the
sections can be coded by reals. Inclusion of a
compact set in a closed section, equality of compact projections and
the splitting bounds on a tree are Borel conditions on the codes.
Existential quantification therefore makes positivity analytic in the
section parameter.

Theorems 4.4.2 and 4.4.8 supply properness, bounding and non-splitting
for the corresponding Hausdorff construction. The grouped version of the
game argument, the passage to Borel names and the transfer of the branch
space to Cantor space all remain to be checked in Lean.

## TBE-OP-1764 and TBE-OP-2613

**Checked in Lean.** Both awards use the same pair of countable-section
ideals under CH, via [CountableSectionJoin.lean](../../lean/TopologyByExample/Theorems/IdealForcing/CountableSectionJoin.lean)
and [IdealApplications.lean](../../lean/TopologyByExample/OpenProblems/Resolved/IdealApplications.lean). This supplies the
negative consistency direction for each question. These proofs do not settle the consistency
of a positive answer in either case. The two questions come from Question 7.4.5
(b) and (c) of *Forcing Idealized*, p. 306. In (c) the printed second
forcing in the hypothesis is $P_K$. The catalogue reads it as $P_J$,
the forcing of the second factor.

The book requires every singleton to be small (§2.1.1, p. 15).
The countable-section ideals satisfy this convention. For comparison
[LuzinJoins.lean](../../lean/TopologyByExample/Theorems/IdealForcing/LuzinJoins.lean) gives a shorter argument under the
hypothesis of a Luzin set in $\omega^\omega$, which follows from CH.
It uses positive singletons, allowed by the catalogue definitions.

For $S\subseteq X=\omega^\omega$ let $I_S$ consist of subsets of Borel
sets disjoint from $S$. Each positive Borel set contains a singleton
from $S$. Thus for nonempty $S$ the quotient is proper and bounding and
satisfies the non-splitting condition of the catalogue.

Take $S=L$ and $T=X\setminus L$ for a Luzin set $L$. A Borel set $B$ lies
in $I_S\vee I_T$ exactly when $B\cap L$ is Borel. In one direction
partition $B$ along $L$. In the other, use the two Borel hulls to separate
the pieces of $B$. The join is proper as an ideal since $L$ is non-Borel.
Indeed, any uncountable Borel subset of Baire space contains a Cantor
set, which is compact and hence nowhere dense. This is impossible inside
$L$. All meagre Borel sets lie in the join.

The identity $x\mapsto x$ is bounded on no positive Borel condition,
since a pointwise bounded subset of Baire space is nowhere dense.
For $x\mapsto\{n:x(n)=0\}$ and any infinite $A$, the set of $x$ where
the image fails to split $A$ is meagre. Both counterexamples use the same
ideal and the same initial condition, the whole space.

## An exact representation under CH

**Checked in Lean.** [JoinRepresentation.lean](../../lean/TopologyByExample/Theorems/IdealForcing/JoinRepresentation.lean)
contains the general representation and the specialisations to atomic
factors and to Fubini products.

Let $I$ be any proper Borel-generated $\sigma$-ideal containing all
singletons on a second-countable $T_1$ space $X$. Under CH it is exactly
the join of two Borel-generated $\sigma$-ideals with dense positive
singletons. In particular the join can be exactly the meagre ideal.

More generally, let $Z$ be second-countable and $\pi:Z\to X$ continuous.
For each $x$ let $V_x$ be a proper $\sigma$-ideal on $Z$ containing every
set missing the fibre over $x$. Put
$$
H(B)=\{x:B\notin V_x\}.
$$
Take the Borel hull ideal generated by the Borel $B$ with $H(B)\in I$.
For a set $S\subseteq X$, let $J_S$ consist of subsets of Borel $B$
such that $H(B)$ misses $S$. The asserted representation is
$$
\{A:\exists B\supseteq A\text{ Borel},\ H(B)\in I\}=J_S\vee J_T
$$
for some disjoint nonempty $S,T$. There is no measurability condition
on $H(B)$.

Under CH list the $I$-positive supports of Borel sets and the $I$-small
Borel sets in two sequences of length $\omega_1$, with repetitions as
needed. At each stage choose two fresh points of the current positive
support outside the small sets listed so far. The exclusions form a
countable union of small sets. Use the first points for $S$ and the
second for $T$. Both sets meet every positive support, while $S$ meets
each $I$-small set countably by Borel generation.

Every Borel witness for membership in either $J_S$ or $J_T$ must
therefore have small support. Since $H(\bigcup_n B_n)=\bigcup_n H(B_n)$
by the ideal axioms, unions of these witnesses still have small support.
Conversely, if $B$ is Borel and has small support, let
$E=S\cap H(B)$, a countable Borel set. The piece of $B$ above $E$ lies
in $J_T$ and its complement in $B$ lies in $J_S$. This proves the equality.

Take $Z=X$, $\pi$ the identity and $V_x$ the ideal of sets missing $x$
for the atomic case. For second-countable $Y$, on $Z=X\times Y$ take $V_x$ to test membership
of the section $B_x$ in any fixed proper $\sigma$-ideal on $Y$. This
gives the Borel hull of the Fubini product.

## Countable sections

**Checked in Lean.** The proofs of
[properness](../../lean/TopologyByExample/Theorems/IdealForcing/CountableSectionProper.lean) and
[the two Borel tests](../../lean/TopologyByExample/Theorems/IdealForcing/CountableSectionTests.lean) use the
[countable-section ideal](../../lean/TopologyByExample/Theorems/IdealForcing/CountableSection.lean). Write $X=\omega^\omega$
and $Y=2^\omega$. Given any nonempty $S\subseteq X$, put a set in $J_S$ if
it has a Borel hull whose every section over $S$ is countable. Each
singleton belongs to $J_S$. Every positive Borel set $B$ contains a copy
of $Y$ in a single fibre. Indeed there is $x\in S$ with $B_x$ uncountable.
Apply the perfect set theorem to $B_x$.

For properness, close a countable model under the operation which, given
a positive condition and a dense open set, produces two disjoint compact
positive refinements in the dense set. First strengthen modulo the ideal
and take the intersection with the given condition. This is positive.
Now take an embedded Cantor set in one section and split it into two.
Start the fusion with a compact refinement in one fibre. Enumerate the
dense open sets of the model and at each stage apply the operation to
each member of the current finite front. The intersection of the
successive unions meets every branch by compactness. Siblings are
disjoint, so these points form an uncountable subset in that fibre.
Every further positive refinement has positive intersection with a
member of each front. This gives the required predensity.

For bounding, given a Borel map $f:X\times Y\to\omega^\omega$, take the
graph of $y\mapsto f(x,y)$ on the uncountable section $B_x$. The graph
is Borel by the coordinate tests and uncountable by projection. A copy of
Cantor space inside it projects injectively to $Y$. Its image in Baire
space is compact, hence bounded in each coordinate. This gives a compact
positive refinement and a pointwise bound.

For the Borel bit tests, pull each test back to the embedded copy of $Y$.
Each colour class has the Baire property there. Apply the perfect
rectangle theorem with one coordinate and no dependence on earlier
indices. It gives a nonempty perfect set and an infinite set of indices
with one bit on the entire product. Another Cantor copy in this perfect
set gives a compact positive refinement. In fact one can prescribe any
ideal admitting positive diagonals and start in any positive reservoir.
The resulting set of indices stays positive.

Take the meagre ideal on $X$ and the countable ideal on $Y$ in the
representation. Under CH there are disjoint nonempty $S,T$ for which
$J_S\vee J_T$ is exactly the Borel hull ideal of sets with countable
sections off a meagre set. The whole space is positive. A Borel set
with meagre projection belongs to this ideal, so every positive Borel
condition has nonmeagre projection. Apply the identity and zero-set
arguments above to the projection. Both failures hold for the very
same join, with all singletons small in both factors. No definability
of the testing sets $S,T$ is assumed.

## More than one Cantor coordinate

**Informal application of the representation.** Fix a finite
$d>1$. On $Y=(2^\omega)^d$ take the ideal generated by Borel sets containing
no product of nonempty perfect sets. This description of smallness on
Borel sets is closed under countable union. In fact, a Borel set containing
no such rectangle is meagre relative to every perfect rectangle after
intersection with it. Otherwise it would be comeagre in a relative open
box and would contain a perfect rectangle. For the latter assertion, take
a sequence of dense open sets in the box. At each step shrink a finite
grid of clopen pieces into the next dense open set one box at a time,
replacing a shared piece everywhere when it shrinks, then split the pieces
in two with decreasing diameters. The final product lies in the intersection.
Now apply Baire category on a proposed perfect rectangle covered by
countably many small Borel sets.

Use this fibre ideal in the representation above, with the meagre ideal
on Baire space as $I$. A positive Borel condition in either factor
refines to $\{x\}\times P$ with $P$ a perfect product. Indeed one section
over the testing set is positive. The perfect conditions form a dense
disjoint sum of finite products of Sacks forcing. Inclusion modulo the
ideal between two such conditions is just inclusion, since failure of
inclusion leaves a relative open box and hence a positive rectangle.

For completeness, properness is given by the usual finite-front fusion.
In a countable elementary submodel first choose a perfect fibre condition.
At stage $n$ take the next dense open set in the model. For each box
of the current finite grid choose, in the model, a perfect refinement in
that dense set and shrink its component pieces throughout the grid. After
all boxes have been treated split every surviving piece into disjoint
perfect subsets with diameters tending to zero. The fusion
condition meets the predensity requirement for each dense set, since
every condition below the fusion has a positive restriction to one of the
finitely many boxes at that stage. All choices before taking the limit can
be included in the finitary closure operation of the catalogue. For bounding,
a Borel map into Baire space is continuous on a comeagre subspace of the
perfect product, by the Baire property applied to a countable basis. Refine
to a perfect rectangle in that subspace and use compactness.

For non-splitting, make the Borel map into $2^\omega$ continuous on a
perfect rectangle in the same way. Each coordinate test is clopen there.
Apply the simultaneous decision version of the product theorem with no
history dependence. A single infinite set of indices has the same bit on
the whole smaller rectangle, after dropping finitely many exceptions.
Indeed an infinite set of bad indices could itself be used as the
subsequence in the theorem.

The full parametrised conclusion is stronger. For a Borel family of bit
tests depending on an arbitrary infinite set $B$, the argument in
[BorelSubsequences.md](borel-subsequences.md) gives one positive condition
and one colour working on infinitely many of the indices of every infinite
$B$ in a single positive reservoir. Both factors have this property.

In the join the projection to the base is still unbounded, and its zero-set
map splits each fixed infinite $A$ outside $M_A\times Y$, where $M_A$
is the meagre Borel set of points whose zero set fails to split $A$.
Thus even
the history-independent consequence fails for the join. This version
has no positive singleton in either factor. It is inspired by the
vertical-section construction in [Journal 48](../../journal/00048-sigma-ideal-proper-forcing-failure/article.md). The CH
representation and the choice of the perfect-rectangle ideal play
different roles.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
