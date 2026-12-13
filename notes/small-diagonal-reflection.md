# Hušek's small diagonal question, problem 17

The ZFC question remains unresolved by this argument. The Lean proofs are in
[SmallDiagonalReflection](../lean/TopologyByExample/Wip/SmallDiagonalReflection.lean).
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
This two-step consequence is informal. More generally a family may be chosen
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

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
