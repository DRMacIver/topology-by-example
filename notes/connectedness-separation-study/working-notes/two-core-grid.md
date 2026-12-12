# Choosing a different row colour in every column

This informal argument combines the two constructions of the
[uniform colouring theorem](two-core-uniform-colours.md). It has
not been formalized in Lean.

Let $X$ be a nontrivial Polish biconnected space without a dispersion
point, and $A,B$ disjoint closed countable dispersion sets. One
possibility is that on a closed subcandidate with at most two
punctures, one of the two inherited sets has an embedding into Cantor
space giving **uncountable image closure to every closed separator
contained in that set**. Here the punctured space must still be a
candidate.

If this possibility fails, after at most two punctures of $X$ we
get the following grid, using the residual notation.

* The rows partition $X\setminus A$ and the columns partition
  $X\setminus B$. Each partition is arranged in countably many
  well-ordered stages, each containing at most countably many
  pieces. Each piece is clopen off its core in what remains at
  its stage. Adjoining its core makes it closed in $X$.
* Each row and each column has a natural-number colour. Every
  nondegenerate connected subset $C$ meets infinitely many columns
  of every colour at its first column stage.
* In **each** column $Q$ meeting $C$ at that stage, $C\cap Q$
  meets infinitely many distinct rows of every colour. These
  meetings contain nonempty relatively open parts of $C$ missing
  both cores. The first row stage for this assertion is computed
  inside $C\cap Q$, and may depend on $Q$.

Thus for any function $h$ from columns to natural numbers, the
union over columns $Q$ of the cells in $Q$ with row colour $h(Q)$
is a dispersion set missing both $A$ and $B$. Its complement is
totally disconnected even though it includes both cores and all
the other cells. One may even skip finitely many columns per stage.
In particular, a set taking only finitely many rows in each column,
with no uniform bound, can be enlarged by both cores and still be
totally disconnected. This last assertion uses the infinitely many
distinct rows, since the finitely many rows can include every colour
from any prescribed finite list.

## Tests allowing both kinds of boundary

Write $D=A\cup B$. We first describe a modification of the row
construction that accepts boundaries in $D$. We may prescribe
countably many continuous Cantor labellings of $A$ in advance.
At each stage require the boundaries of the scheduled opens to
have countable image closure under all these labellings. This is
possible since a marked basic open is defined using **every**
labelling and we can interleave bits.

Use the stages and the possible puncture from the uniform colouring
argument for $A$. At each removed region in its closed remainder
$K$, use the schedule with the auxiliary dispersion set $X\setminus A$
restricted to $K$. As in that argument, the finite union $G$ of the
preceding scheduled closures is totally disconnected. In addition,
before each scheduled choice record the binary tree test on $G$
retaining nodes meeting $D$, with continuous bits on $D$. This
works because $G$ is closed in the ambient space at that step, so
the children have disjoint closed traces in $D$. Use the restrictions
of these bits to $A\cap K$ as extra requirements for the current
choice. As usual the requirements concern countability of image
closure for the combined map. Record the analogous test for the
final totally disconnected remainder. After the possible puncture
restrict all tests to the residual $D$ and combine them into a
single continuous labelling $f$ of $D$.

For clarity, the [tree test](two-core-boundary-orders.md#testing-small-boundaries-against-a-totally-disconnected-space)
on a closed totally disconnected $G$ only needs to follow points
of $G\cap D$. If a nonempty proper open part of a nondegenerate
connected set has closure inside $G$, every nonempty clopen of
that closure meets the relative boundary and is uncountable.
Consequently if the boundary is contained in $D$, its labels
have uncountable closure. This holds also for a test made before
a puncture, since the connected set in question still lies in
the original space.

We get the following row property. Let $V$ be nonempty and open
in a nondegenerate connected set $C$, with
$$
\partial_C V\subseteq D,\qquad
\overline{f(\partial_C V)}\text{ countable}.
$$
Take the first removed region meeting $V$. It exists since otherwise
$V$ lies in the final totally disconnected remainder, impossible
for $V=C$ and ruled out by its tree test for proper $V$. At this
stage $V$ and its relative closure lie in $K$. Choose a marked
basic open meeting $V$. For each desired colour, at each step
scheduled for that pair let $U$ be the chosen open.

The set $W=V\cap U$ is open in $C$ since $V$ lies in $K$. It is
nonempty and proper by total disconnectedness of the closure of
$U$. Its relative boundary lies in
$\partial_C V\cup\partial_K U$. The first part has countable
image closure for the test on $G$ by projection from $f$, and
the second by the scheduled choice. Thus $W$ cannot be contained
in $G$, since $G$ is closed and the tree test would apply.
The open part $W\setminus G$ remains nonempty on removing $D$,
as every nonempty open part of $C$ is uncountable and $D$ is
closed countable. This gives the required relatively open part
inside the row of that step. Repetition gives infinitely many
distinct rows. In particular the conclusion for $V=C$ does not
require a boundary hypothesis.

## Installing the columns

Now work in the space left after the row construction. Use the
same construction with $B$ as core and require each scheduled
boundary to have countable image closure for $f$ restricted to
$B$. The separator alternative still fails here. Indeed a closed
subcandidate of a punctured space is the restriction of its ambient
closure, and that closure is a candidate since the subcandidate is
connected and has no dispersion point. Thus the two possible
punctures are covered by the initial exclusion. The row property
persists for all connected subsets after the second puncture.

Apply the column property with $V=C$. At the first column region
meeting $C$, the whole of $C$ lies in its closed remainder $K$.
A column there, before restriction to the residual space, is given
off $B$ by
$$
Q=(U_n\setminus\bigcup_{i<n}U_i)\setminus B.
$$
To use the row property one must account for the deletion of $B$.
Instead take the open part of $C$
$$
V_n=C\cap\left(U_n\setminus\bigcup_{i<n}\overline{U_i}^{\,K}\right).
$$
It contains $C\cap Q$ because the extra boundaries are in $B$,
and agrees with it off $B$. Its boundary in $C$ is contained in
the finite union of the scheduled boundaries through step $n$.
Hence $V_n$ passes the row test whenever it is nonempty. The open
parts given by that test avoid $D$, so lie in $C\cap Q$ itself.
Since $C\cap Q$ is dense in $V_n$, they enter the same first
row region. Indeed the remainders are closed and each region is
open there. This proves the grid assertions.

## Longer finite lists

The order of construction matters. One can use any finite list of
the two cores, including repetitions, if the separator alternative
is excluded on subcandidates after the corresponding number of
punctures. Require each new scheduled boundary to pass all earlier
combined tests. Beginning with $V=C$ in the last construction,
choose a column of the prescribed colour at the first stage meeting
$V$. Replace $V$ by its intersection with the open difference used
above, keeping the core points in that difference. This intersection
is open in $C$ because the old $V$ lies in the stage remainder.
Its boundary is contained in the old boundary and finitely many
new scheduled boundaries, so it still passes every earlier test.
Repeat backwards. At the end remove $D$ from the nonempty open
part. This realizes every finite prescription on every such $C$,
even with earlier colours chosen as functions of the later pieces.

## Repeating one core without further punctures

For a single core $A$ one can run $\omega_1$ schedules using the
same stages and at most one puncture in total, assuming failure of
the separator alternative for $A$ through one puncture. The colours
can now be witnessed on $B$ itself. In every nondegenerate connected
$C$, at its first region, any nonempty finite prescription of colours for
different schedules is met infinitely often on $C\cap B$. Moreover
one may first restrict to **any atom of a later schedule** meeting
$C$ at this stage. Here an atom is one individual difference off
$A$, before grouping by colour.

Indeed, fix the remainders, marked regions and possible puncture
once as in the uniform colouring proof. At each region independently
run schedules indexed by countable ordinals with auxiliary dispersion
set $B$. In schedule $\xi$ require the boundaries to pass all
the tests for $K\setminus(B\setminus G)$ from all schedules
$\eta<\xi$ at that region, in addition to the usual requirements.
These form a countable list on the same $A\cap K$. In particular
tests in a stage before the puncture are used there before restriction.

Choose the first region meeting $C$. For the optional initial
restriction take the open difference inside $C$ corresponding to
the specified later atom, as for $V_n$ above with $A$ in place of
$B$. Otherwise start with $C$. In decreasing order of the prescribed
indices, choose a marked basic open meeting the current open part
and a step scheduled for that open and the desired colour. The
intersection with the step's open set passes the test for
$K\setminus(B\setminus G)$, because its boundary lies in the union
of that step's boundary and finitely many boundaries from later
schedules. It is proper by total disconnectedness of the scheduled
closure. Hence there is a meeting with $B$ outside $G$ in this
intersection, as in the uniform colouring proof. Intersecting with
the open difference thus leaves a nonempty open part, and all
its $B$ points have the requested colour. Its boundary still
passes the tests for all earlier schedules. At the last choice
one can use infinitely many repetitions, giving distinct witnesses.

The [colouring audit](two-core-synthesis.md#2-which-constraints-matter-for-a-construction)
shows how regrouping a single colouring already gives the finite
prescriptions and later-atom incidences. The boundary conditions
are the additional feature of these schedules.

The argument gives no connected subset of a prescribed cell or
union of cells. It does not exclude the grid or settle existence
of the original space.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
