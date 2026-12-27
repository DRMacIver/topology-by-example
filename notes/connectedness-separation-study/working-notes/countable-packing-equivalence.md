# A single witness for countably many disjoint dispersion sets

Call a nontrivial Polish biconnected space without a dispersion point a
*candidate*. A subcandidate is a subspace that is itself a candidate.
A *dispersion set* is a set meeting every nondegenerate connected subset.
In a biconnected space any two nondegenerate connected subsets intersect.

**Theorem.** If a candidate exists, there is a candidate carrying a sequence
of pairwise disjoint countable dispersion sets whose union is closed and
discrete. We may require every nondegenerate connected subset to meet
each member infinitely often. In particular, for each member $D$ and
any compact subset $K$ of the ambient space, $D\setminus K$ still disperses.

The witness can change. This gives a reduction of Lipham's question and
leaves existence open. The proof is in
[Conj5BridgeCountable](../../../lean/TopologyByExample/Wip/Conj5BridgeCountable.lean)
and its imports. The step beyond the [finite argument](two-core-swaps.md)
is to produce all the sets on **one** space. We will make countably many
choices on varying subspaces, then make a single countable deletion from
a fixed subspace.

## Two preliminary observations

Call a set *small* if deleting a finite set makes it totally disconnected.
We use the [finite deletion and component facts](../../../lean/TopologyByExample/Theorems/ConnectedCuts/Conj5RestorationBasic.lean).
In a candidate, a small set becomes totally disconnected after deleting
at most one point. A nonsmall Polish subspace contains a subcandidate,
namely its unique nondegenerate component. Finite punctures preserve
candidates.

It suffices to find, on one candidate, pairwise disjoint countable sets
$D_n$ with small complements. Choose a point $p_n$ for each so that
$D_n\cup\{p_n\}$ disperses. If some point is chosen infinitely often,
retain those indices and puncture the space there. Otherwise, if some
$D_k$ contains infinitely many $p_n$, retain those indices except $k$,
thinning to make the chosen points distinct. The enlarged sets are then
disjoint. In the remaining case each enlarged set meets only finitely
many others, so greedy selection works. See
[the thinning lemma](../../../lean/TopologyByExample/Wip/Conj5BridgeThin.lean).

Apply the [graph refinement](two-core-countable-graph.md) to the union.
It preserves the candidate and makes the union closed discrete. Finally
partition the indices into infinitely many infinite blocks and take the
union within each block. Each nondegenerate connected set meets every
block infinitely often. Every compact set meets the entire union in only
finitely many points.

## Countable supports

Suppose the theorem fails and fix a candidate $X$. By a *support* for
a subcandidate $Y$ we mean a countable $T\subseteq Y$ such that every
countable deletion in $Y$ missing $T$ leaves a candidate.

Every subcandidate contains a further one with a support. Indeed some
countable $T$ meets every countable deletion leaving a small set, since
otherwise we could recursively choose disjoint such deletions and apply
the thinning lemma. For each countable $A$ missing $T$ in the subcandidate
under consideration, let $C_A$ be the unique nondegenerate component
after deleting $A$. It is a candidate. The closures of these components
in the subcandidate decrease as the deletions increase. Second countability
gives a countable subfamily of closures with the same intersection. Take
$A$ to be the union of the corresponding deletions. Now $C_A$ has least
closure. Take any countable $B\subseteq C_A$ missing $T\cap C_A$.
Then $B$ misses $T$, so
$$
C_{A\cup B}\subseteq C_A\setminus B\subseteq\overline{C_{A\cup B}}.
$$
The middle set is connected and hence equals the component on the left.
Thus $T\cap C_A$ supports $C_A$.

Any two supports in $X$ meet. If they were disjoint, delete the opposite
support from each of their witnesses. The two resulting candidates meet
outside both supports. By the
[Polish intersection theorem](../../../lean/TopologyByExample/Theorems/ConnectedCuts/Conj5IntersectionDispersion.lean)
their intersection contains a countable set dispersing one of them,
contradicting protection by its support. These are the
[countable support arguments](two-core-transversals.md), formalized in
[Conj5BridgeSupport](../../../lean/TopologyByExample/Wip/Conj5BridgeSupport.lean).

## Returning to the same space

Fix a supported subcandidate $Y$ with support $T$. We claim that on some
subcandidate of $Y$, every pair of further subcandidates meets on $T$.

Otherwise choose two subcandidates of $Y$ with disjoint traces on $T$.
Set one aside as $B_0$ and repeat inside the other. This gives
subcandidates $B_n$ with pairwise disjoint traces on $T$. We need no
assumption on the intersection of the decreasing sequence used to
choose them.

Inside each $B_n$ choose a subcandidate with support $U_n$. Form
$$
Z=Y\setminus\bigcup_{n<\omega}(U_n\setminus T).
$$
This is a candidate because the deletion is countable and misses $T$.
The sets $D_n=U_n\cap T$ are pairwise disjoint subsets of $Z$. For each
$n$, the Polish space $Z\setminus D_n$ misses **all** of $U_n$. If it
were nonsmall it would contain a subcandidate and therefore a support
disjoint from $U_n$. This is impossible. Thus every $D_n$ has small
complement in the same candidate $Z$, contradicting the thinning lemma.
This proves the claim. See
[Conj5BridgeTraces](../../../lean/TopologyByExample/Wip/Conj5BridgeTraces.lean).

## Arbitrary connected sets

By the [marked-pair argument](two-core-marked-pairs.md), pass to a
subcandidate $W$ in which two nondegenerate connected subsets missing
each other on $T$ must have the same dispersion point. They need have
no regularity as subsets of $W$.

If any nondegenerate connected subset has a dispersion point $p$,
repeatedly split it into connected arms meeting only at $p$, retaining
one arm each time and splitting the other. Each arm has dispersion
point $p$. Every nondegenerate connected subset of $W\setminus\{p\}$
meets every arm on $T$. Otherwise it would share a dispersion point
with that arm, whose unique dispersion point is $p$.
Thus the marked traces of the arms with $p$ removed give the desired
family on the punctured candidate, even when $p\in T$.

Otherwise every two nondegenerate connected sets meet on $T$. Puncture
one of them at a common marked point. It stays nondegenerate and connected
by finite removal, so there is a second common marked point.

## Changing one letter at a time

In this last case use the graph refinement on $T\cap W$. Any two
nondegenerate connected subsets still share two marked points, since
the map to the original space is continuous and injective. Here is the variant of
the [carrier construction](two-core-equivalence.md) used in
[Conj5BridgeCarrier](../../../lean/TopologyByExample/Wip/Conj5BridgeCarrier.lean).

Take an open presentation of the refined space by a zero-dimensional
Polish space with unique names over marked points. A word is an infinite
sequence of names of a single point. Use words as labels on the right
and pairs of words over the same point differing in at most one letter
as labels on the left. Both label spaces are homeomorphic to Baire
space. Over each label space take a totally disconnected Polish strip
as in the carrier construction. Match a dense set of pairs to
their first entries and another dense set to their second entries.
Use distinct base points for the matches and include all the marked
points. The matched points form a countable closed
discrete set in the resulting space.

Every continuous binary colouring factors on each strip through its
labels. Density forces the colour of a pair to agree with both entries.
Changing successively longer initial segments and taking a limit shows
that all words over the same point have the same colour. The projection
from words to the base is an open surjection, since cylinder images are
finite intersections of open images of sets of names. The colouring
therefore descends continuously to the connected base and is constant.

Each nondegenerate connected subset visits two distinct matches, so
its projection is nondegenerate. The common marked points of two such
projections lift uniquely. This gives biconnectedness and rules out
dispersion points, since two arms at a dispersion point would share
just one point.

For each position $i$, delete the matches where the first word of
the pair and the matched word differ at $i$. Reading the corresponding
letter on the two strips now gives a continuous map to the space of
names. It distinguishes the surviving matches because their base
points are distinct. A nondegenerate connected set would have to
visit two of them, which is impossible.
Thus these countable sets disperse, and they are pairwise disjoint
because a match changes at most one letter. Their union is closed
discrete as a subset of the closed discrete set of matched points.
This gives the final contradiction.

This note was written by Codex (OpenAI's AI model) working under the
direction of Lucas Wiman.
