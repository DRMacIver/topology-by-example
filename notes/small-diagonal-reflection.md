# Hušek's small diagonal question, problem 17

The ZFC question remains unresolved by this argument. The Lean proofs are in
[SmallDiagonalReflection](../lean/TopologyByExample/Theorems/SmallDiagonalReflection.lean).
Here csD means compact Hausdorff with a small diagonal.

## Changing the hypothesis

Given a family of closed sets $\mathcal F$ on $X$, write
$$
C(x)=\bigcap\{D\in\mathcal F:x\in D\},
$$
taking the empty intersection to be $X$. If $X$ is csD and $|\mathcal F|\le\aleph_1$,
it suffices for every $C(x)$ to be metrizable. The cells can overlap.
Lean's `metrizable_of_cells` presents the family as an increasing union of
countable families indexed by $\omega_1$, obtained by enumerating and taking
initial segments.

In fact, by `metrizable_of_local_cells`, one may choose a separate such family
on the closure of **each countable subset**, with no compatibility between
choices. The [monotonically retractable proof](../lean/TopologyByExample/OpenProblems/Solutions/TbeOp3889.lean)
also handles noncompact spaces. In the compact Hausdorff case a retraction
fixing the countable set has closed image containing its closure. A countable
network on the image yields metrizability by compactness, so the empty family
already works there. The local theorem dispenses even with monotonicity of
the choices.

For example, `metrizable_of_fibres` allows a continuous map to a space having
at most $\aleph_1$ open sets separating ordered pairs, with metrizable fibres.
Take complements of preimages of those opens. The cells are precisely the
fibres. A Hausdorff target of weight at most $\aleph_1$ qualifies. The split
interval projecting to the unit interval illustrates the difference in
structural hypotheses before imposing a small diagonal. Its fibres are finite
but it is separable and nonmetrizable, so it cannot be monotonically retractable.

[Dow and Hart, Theorem 2.4](https://arxiv.org/pdf/1109.1736#page=5)
treat a metric base with fibres of weight at most $\aleph_1$. We can allow
weight at most $\aleph_1$ on **both** sides. Indeed each closed fibre is csD,
and applying the map theorem there to the identity gives metrizability.
The two-step argument is formalised in `metrizable_of_separated_fibres`.
More generally a family may be chosen
afresh in each closed cell, iterating by well-founded induction if every leaf
is metrizable. This gives no inference from metrizability only at the limits
of infinite branches.

## Why the covering argument works

Put $A=X^2\setminus\Delta$. Every uncountable subset of $A$ meets some
compact $K\subseteq A$ uncountably, by taking the closure of the subset
supplied by the small diagonal. Call this property capture. It implies that
any increasing open cover indexed by $\omega_1$ covers at a bounded stage.
Otherwise choose a point escaping each stage. Some compact part contains
points at unboundedly many indices (also true if a point repeats unboundedly),
contradicting a finite subcover.

Here is the general lemma `Captures.lindelof`. For any subset $A$ with capture,
use closed tests in the ambient space. If $A\cap C(x)$ is Lindelöf for every
$x\in A$, then $A$ is Lindelöf.

1. Fix an open cover. For each $x$ choose a countable part covering its cell
   inside $A$. Adjoin the complement of the cell defined by the tests up to
   stage $\alpha$. These increasing open unions cover $A$, so at some countable
   stage the chosen part already covers the larger cell inside $A$.
2. Fix a stage and let $B$ consist of the points whose stage cell inside $A$
   can be covered by a countable part. Choose such a part for each point of $B$.
   If no countable part covers $B$, recursively choose $p_\alpha\in B$ outside
   all parts chosen for earlier points. Take compact $K\subseteq A$ containing
   unboundedly many terms.
3. There are only countably many finite intersections of stage tests.
   Choose $p_\alpha\in K$ beyond all bounded occurrence sets in $K$ for these
   intersections. Every finite collection of tests true at $p_\alpha$ holds at
   some later term in $K$. Those later terms avoid the open union chosen for
   $p_\alpha$. Compactness therefore gives a point of its stage cell in $K$
   outside that union, a contradiction.
4. Accumulate the countable covers of these sets $B$ over initial segments.
   Boundedness of increasing open covers finishes the proof.

Thus closed tests on the **square** need only leave cells Lindelöf off the
diagonal (`metrizable_of_square_cells`). Tests on $X$ pull back along both
projections, leaving products of compact metrizable spaces, hence second
countable. Finally a Lindelöf off-diagonal gives countably many continuous real
functions separating points by taking a countable subcover of the open sets
where a function distinguishes the two coordinates.

## Separable reduction and the remaining difficulty

For the [Dow–Pavlov reduction, Corollary 5](https://webpages.charlotte.edu/~adow/pfadiag.pdf#page=2)
we assume every countable set has metrizable closure. A closed subspace cannot
map onto $2^{\omega_1}$, since lifting a countable dense set would give a
compact metrizable subspace still mapping onto this nonmetrizable cube.
The Juhász–Szentmiklóssy free sequence theorem used in TBE-OP-1090 now gives
countable tightness. Otherwise a convergent free sequence of length $\omega_1$,
paired with its limit, contradicts capture. The compact square is then countably tight.

In a countably tight ambient space, capture implies Lindelöfness once
$A\cap\overline S$ is Lindelöf for every countable $S$. Otherwise choose points
recursively escaping countable subcovers of the closures of the earlier points
inside $A$, retaining all previous choices of cover elements. Countable tightness
puts every point of the closure of the sequence in the closure of a countable
initial segment. Capture passes to the intersection with this closed subspace,
so the resulting increasing cover stabilizes, contradicting the choice of points.
For the square, take the two countable projections of $S$ and use the product of
their metrizable closures.

Consequently a counterexample contains a fixed separable closed nonmetrizable
subspace on which **every** family of at most $\aleph_1$ closed tests leaves
a nonmetrizable cell. That cell again contains a separable closed counterexample.
The obstruction is finding even one family that works simultaneously at all
points of a separable compactum. Choosing tests separately for each point
would be vacuous, since a single closed singleton suffices at that point.

## Splitting compact families

Let $T$ be compact Hausdorff with at most $\aleph_1$ open sets separating
ordered pairs. Let $K_t\subseteq X$ have closed graph in $T\times X$.
There are two further Lean results.

* In `captures_nonmetrizable`, the set
  $B=\{t:K_t\text{ is nonmetrizable}\}$ has capture in $T$.
  In particular, for metric $T$, every uncountable subset of $B$ has an
  uncountable part whose closure is contained in $B$. This closure contains
  a Cantor set. For arbitrary $T$ as above, $B$ is Lindelöf by applying
  `Captures.lindelof` with the complements of the separating opens.
* In `compact_split`, given any uncountable $S\subseteq B$, there are
  disjoint closed $D_0,D_1\subseteq X$ and a compact $L\subseteq B$ such that
  $L\cap S$ is uncountable and both $K_t\cap D_i$ are nonmetrizable for
  **every** $t\in L$. The preliminary conclusion with just uncountably many
  successful indices requires no topology on the indices (`uniform_split`).

To prove the first assertion take the triples $(t,x,y)$ with $x,y\in K_t$
and $x\ne y$. They have capture, since the ambient product is compact and
we pull back the off-diagonal and impose a closed condition. Capture passes
to continuous images, to intersections with closed sets and to inverse
images under continuous maps from compact spaces to Hausdorff spaces.

Cover these triples by the open sets on which a single continuous real
function distinguishes $x$ and $y$. Use the stage argument above with the
closed tests pulled back from $T$. Stop before the final boundedness step.
We have an increasing sequence of open unions, each using countably many
functions, that together cover the triples above all metrizable members.
Above a nonmetrizable member no stage can suffice, since the functions
would embed it into a countable product of lines. Nor can all stages together
suffice there, by boundedness on the closed slice of triples over that
parameter. Consequently $B$ is exactly the projection of the part left over,
which is relatively closed in the triples. This is `Captures.parameters`.
With a countable separating family one can use `countable_tests` directly,
so a single countable list of functions works simultaneously on all
metrizable members.

For the second assertion, every nonmetrizable member has two distinct
points having no relatively second countable neighbourhood. Indeed,
deleting one point leaves a space with capture by pairing with the deleted
point. If it is locally second countable it is Lindelöf by
`Captures.hereditarily`. Indeed a right-separated sequence of
length $\omega_1$ would have uncountably many terms in a compact set
covered by finitely many second countable patches. Countably many patches
and the deleted point would now cover the member. Its off-diagonal would
be a countable union of second countable pieces, a contradiction.

Choose a pair of such points per index. Compact capture and a finite cover
by rectangles with disjoint coordinate closures give one rectangle working
uncountably often. The closures split those members, since a compact
metrizable piece would give a second countable neighbourhood of the
chosen point. Apply the first assertion successively to the two restricted
families and intersect the two compact parameter sets.

## Applying the split to arbitrary decisions on a dense set

Here is an informal consequence for the separable case. By
[Dow and Hart, Lemma 2.10](https://arxiv.org/pdf/1109.1736#page=8)
we can start with a separable nonmetrizable csD compactum $X$ and a metric
compact quotient $p:X\to M$ with a perfect set $P$ of nonmetrizable fibres.
Fix a countable dense $D$ and **any** family $\mathcal E$ of at most
$\aleph_1$ subsets of $D$. Write $e(d)$ for the membership vector of $d$.
Form the compact graph
$$
G=\overline{\{(p(d),e(d),d):d\in D\}}
\subseteq M\times 2^{\mathcal E}\times X.
$$
Let $K_{t,u}$ be the section in the last coordinate. For each $t\in P$
at least one such section is nonmetrizable. Indeed these sections cover
$p^{-1}(t)$ by compactness. Use as closed tests the projections to $X$
of the graph over $t$ restricted to individual finite patterns on
$\mathcal E$. For a point in $K_{t,u}$ its cell is contained in $K_{t,u}$,
by compactness over all finite restrictions of $u$. If every section were
metrizable, the closed-test theorem on $p^{-1}(t)$ would contradict the
choice of $P$.

Select one successful label per $t\in P$ and apply `compact_split` to the
graph with parameter space $M\times 2^{\mathcal E}$. The resulting compact
set of labels projects onto a compact subset of $M$ meeting $P$ uncountably.
Thus even after these arbitrary decisions there is a Cantor set of base
points in $P$ at each of which **the same two disjoint closed sets** cut
nonmetrizable pieces out of a single compatible section. The label $u$
can depend on the base point.

## The countable limit obstruction

For a metric parameter space one can repeat the split down a binary tree.
Within each compact perfect parameter patch, handle the finitely many current
members in turn, shrinking to a perfect patch after each split. Retain two
disjoint small perfect parameter patches for the next round, with diameters
tending to zero. The resulting Cantor set of parameters supports a tree
of nonmetrizable closed pieces in every fibre, with disjoint siblings.
The choices at each finite level depend only on the finite parameter patch.
Compactness guarantees nonempty intersections along infinite branches.

There is a concrete reason why nonmetrizability at the limit needs more
work. **Conditionally** on any nonmetrizable csD compactum $N$, take the
compact metric tree of finite and infinite binary words, coding a finite
word by padding it forever with a third symbol. Replace every isolated
finite word by a copy of $N$ and leave every infinite word a singleton.
Equivalently take the product with $N$ and collapse the fibres over infinite
words. The equivalence relation is closed, so the quotient is compact Hausdorff.
It is csD. For uncountably many distinct pairs projecting off the diagonal,
a fixed positive lower bound on projected distance works uncountably often.
In the remaining case uncountably many pairs are in a single copy of $N$,
where its small diagonal applies.

The inverse image of every prefix cylinder is nonmetrizable, yet every
infinite branch has singleton intersection. Taking this as a constant family
over the Cantor set makes the failure uniform in the parameters. If siblings
are required to cover the parent, a variant uses the Cantor set as base
and replaces a countable dense set of points by copies of $N$. Fix a point of $N$ and take the closed
subspace of $2^\omega\times N^\omega$ where coordinate $n$ equals that
fixed point off the $n$th base point. The same pair argument applies. Every prefix cylinder
is still nonmetrizable, while only countably many branches are nonmetrizable
at the limit. These examples concern the inference from finite levels alone.
Neither supplies a ZFC counterexample to problem 17.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
