# A single test for separators or a partition of the other core

This is an informal extension of the [common boundary test](two-core-boundary-orders.md)
and the [colouring of a tail](two-core-convergent-cuts.md#one-colouring-for-all-sufficiently-late-cuts).
It has not been formalized in Lean.

Let $X$ be a nontrivial Polish biconnected space without a dispersion
point, called a candidate. Fix a closed countable dispersion set $A$.
One of the following holds.

1. On some closed subcandidate, possibly punctured at one point,
   there is a topological embedding of the inherited $A$ in Cantor
   space under which **every closed separator contained in the
   inherited set has uncountable image closure**.
2. There is a set $P$ of at most one point of $X$ with the following
   property for **every** countable dispersion set $B$ of $X$ disjoint
   from $A$. There is an embedding $e:A\setminus P\to 2^{\mathbb N}$
   and a colouring of $B\setminus P$ by the natural numbers. For
   every nondegenerate connected $C\subseteq X\setminus P$ and
   every nonempty relatively open $V\subseteq C$ satisfying
   $$
   \partial_C V\subseteq A,\qquad
   \overline{e(\partial_C V)}\text{ countable},
   $$
   **every colour occurs infinitely often in $V$**.

In particular take $V=C$. The colour classes partition the opposite
dispersion set into countably many disjoint dispersion sets of the
punctured candidate. They need not be closed, even if $B$ was closed.
The exceptional point is independent of $B$. For any countable list
of choices of $B$ the embeddings in the second conclusion can be
combined into one by collecting their bits.

The first conclusion is equivalent on the indicated space to
connectedness after deleting **any** subset of the inherited $A$
with countable image closure. Indeed if the deletion disconnects,
the closures of the two sides cover the space by density. Their
intersection is a closed separator contained in the deletion.
The reverse implication is immediate.

## Selecting a region independently of the opposite core

Work first in a closed subspace $K$ of $X$. We will also use this
construction in a closed subspace of a single puncture, with the
corresponding residual sets. All opens, closures and boundaries
in the construction are relative to $K$. Call a subset of $A\cap K$
thin for a labelling if its image has countable closure. Labellings
are continuous maps to Cantor space. Countably many labellings
can be enforced simultaneously by interleaving bits, since a
compact countable set has compact countable projections. Including
the indicators of a countable clopen base makes the combined map
an embedding.

Consider nonempty open sets $U$ with totally disconnected closure
and boundary contained in $A$. Fix a countable base for $K$. Mark
a nonempty basic open $O$ if for **every** labelling of $A\cap K$
there is such a $U$ containing $O$ with thin boundary. Let $R$
be the union of the marked opens. For each unmarked basic open
choose a labelling witnessing failure. Combine these into $g$.
Then any admissible $U$ with boundary thin for $g$ lies in $R$,
since every basic open inside it is marked.

Suppose $R$ is nonempty. We explain how to colour $B\cap R$ and
record tests on $A\cap K$. The only property of $B$ needed here
is that $K\setminus B$ is totally disconnected and $B$ misses $A$.
Schedule all pairs of a marked open and a natural number. At each
step choose $U$ covering the scheduled open, with boundary thin
for $g$ and the extra test below. Give the scheduled colour to
all as yet uncoloured points of $B\cap U$. These choices cover $R$.

Write $G$ for the finite union of previously chosen closures,
initially empty. Maintain that
$$
Z=K\setminus(B\setminus G)
$$
is totally disconnected. Since it contains $A\cap K$, use the
[binary tree test](two-core-boundary-orders.md#testing-small-boundaries-against-a-totally-disconnected-space)
for $Z$ as the extra test, and record it. In particular no
nonempty proper open part of a nondegenerate connected set with
boundary thin for this test and contained in $A\cap K$ can have
its relative closure contained in $Z$. This assertion only requires
the **closure of the open part** to be in $Z$. The connected set
itself can extend outside $K$.

To check the invariant, any nondegenerate connected $C$ in $K$
has a point outside $F=\overline U$ by total disconnectedness
of $F$. If $C$ misses $F$, it already meets $B\setminus G$.
Otherwise apply the test to $C\setminus F$, whose relative
boundary lies in $\partial_K U$. Its closure meets $B\setminus G$,
and that meeting is outside $F$ since the boundary misses $B$.
Thus $B\setminus(G\cup F)$ still disperses $K$.

Now let $V$ be as in the second conclusion, with $V\subseteq K$
and $V$ meeting $R$. Assume its boundary is thin for all recorded
tests and its closure in $C$ lies in $K$. Given a colour, choose
a scheduled step for that colour and a marked open meeting $V$.
Then $W=V\cap U$ is nonempty and open in $C$, even when $C$ is
not contained in $K$. It is proper since $F$ is totally disconnected.
Its relative boundary lies in
$$
\partial_C V\cup\partial_K U,
$$
thin for that step's test. Its closure in $C$ therefore meets
$B\setminus G$, inside $W$ because the boundary misses $B$.
This gives a point of the desired colour. To get infinitely many
distinct points, schedule each pair infinitely often. The witnesses
at later steps miss all earlier closures.

## Iterating on closed remainders

Assume the first conclusion fails. Starting at $K=X$, whenever
$R$ is nonempty remove it, taking intersections at limits. The
regions are disjoint. The process stops at a countable stage since
each removal loses a basic open of $X$ meeting the current closed
set and missing the next. None of these choices depends on $B$.

If the final remainder is empty we are done with the removals.
Otherwise it is connected. In a separation at least one clopen
side would be totally disconnected by biconnectedness, so every
basic open inside that side would have been marked. A singleton
would itself have been marked. If the remainder has a dispersion
point, puncture there, leaving a totally disconnected remainder.

In the remaining case $K$ is a closed candidate with no marked
open. The embedding obtained by augmenting $g$ cannot satisfy the
first conclusion. Hence some closed separator inside $A\cap K$
is thin for $g$, yet no nonempty open set with totally disconnected
closure has boundary contained in that separator. This is precisely
the [exceptional case of local refinement](two-core-boundary-orders.md#obtaining-a-side-with-totally-disconnected-closure).
By that argument puncture $K$ at the exceptional point $p$.
On $K'=K\setminus\{p\}$ there is a preliminary labelling such
that for every closed separator in the residual $A$ thin for it,
both sides of any separation of the complement have totally
disconnected closures in $K'$.

Form $R'$ and $g'$ anew on $K'$. Combine $g'$ and the preliminary
labelling into an embedding. Again the first conclusion fails,
so choose a thin closed separator. Both open sides lie in $R'$
by construction, leaving at most countably many points outside
$R'$. Remove $R'$ by the same colouring procedure. The remainder
is totally disconnected since a countable metric space is totally
disconnected.

## Assembling the tests

Let $P$ consist of the puncture, if used. Perform the indicated
colourings for the given $B$, using the original $B$ before the
puncture and its restriction afterwards. Give any remaining points
arbitrary colours. On the final totally disconnected remainder
also record its binary tree test. Each earlier stage is closed
after restriction to $X\setminus P$, and all its recorded bits
restrict to continuous bits on a closed part of $A\setminus P$.
Extend each to the whole residual $A$ by separating the two closed
traces with a distance ratio at an omitted threshold, using a
constant if one trace is empty. Include all these bits in $e$.

For a given $C,V$ in the assertion, use the first region meeting
$V$. The whole of $V$ lies in the corresponding closed remainder,
and hence so does its relative closure in $C$. The local argument
therefore applies. If no such region exists, the closure lies in
the final totally disconnected remainder. This is impossible for
$V=C$, and for proper $V$ it contradicts the final tree test.
This proves the assertion.

## The closed cover in the second construction

The same argument yields the finite-union conclusion of the
[descent](two-core-descent.md) for the prescribed $A$ when the
first alternative here fails. Write $Y=X\setminus P$ and
$D=A\cap Y$. In each removed region use the scheduled sequence
$(U_n)$ from its own stage. Take the differences
$$
T_n=(U_n\cap Y)\setminus\left(D\cup\bigcup_{i<n}U_i\right),
$$
keeping the pieces from different stages distinct. Add one final
piece consisting of the last totally disconnected remainder minus
$D$ if needed. Discard empty sets. The result is a countable
partition of $Y\setminus D$.

Each difference is clopen in its stage off $D$, since each $U_i$
has boundary there contained in $A$ before restriction. The stage
is closed in $Y$, so adjoining all of $D$ to each difference
gives a closed set in $Y$. This works also at a limit stage.
The enlarged pieces meet pairwise exactly in $D$. In the order
of the stages and then of the schedules, the original differences
are successively clopen off $D$ in what remains.

Every nondegenerate connected $C$ meets infinitely many distinct
differences **at its first region**. Indeed apply the local proof
to $V=C$. Each witness in $B$ at step $n$ misses all earlier
closures in that stage, so lies in the corresponding difference.
Thus even a finite union of enlarged pieces from different stages
is totally disconnected. More generally the union of any selection
using only finitely many pieces per stage is totally disconnected.
For this cover alone one can dispense with the second core by
using $B=X\setminus A$ in the construction. The local tests use
countability of $A$ and do not need countability of $B$.

Under a [finite bound on disjoint countable dispersion sets](two-core-finite-packing.md)
across subcandidates, the first conclusion is therefore forced if
a second disjoint countable dispersion set exists. The argument
does not rule out either conclusion in general. In particular a
colour class meeting every nondegenerate connected set need not
meet every separator.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
