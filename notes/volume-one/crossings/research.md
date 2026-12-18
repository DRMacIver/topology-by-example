# Connected crossings in Volume 1

The three theorems below are proved in `TopologyByExample.Crossing`.
Throughout, $X$ is a perfectly normal compact Hausdorff space.
The last two results also assume local connectedness.

## 1. Compact lifts in ZFC

[`compact_lift`](../../../lean/TopologyByExample/Theorems/Crossing/CompactLift.lean)
extends [§1 of the lift argument](../../compact-lifts-and-crossings.md)
to every compact connected locally connected subset $L$ of a compact
metric quotient. Fix $W$ containing the inverse image of $L$. Suppose
that pairs in any one fibre over $L$ lie together in connected
second-countable subspaces of $W$, and that countably many compact
second-countable sets together meet every nontrivial fibre over $L$.
Then any prescribed countable subset of the inverse image lies in
one connected second-countable subspace of $W$.

The argument on an arc used endpoints of gaps. In a connected basic
open set meeting the image of one of the compact sets, each component
of the complement of that image has a point of contact with the image
inside the basic set. These components are open, so only countably
many such contacts need to be lifted. This lets us use the entire
image of a path in the application below.

## 2. The crossing criterion under OCA

[`locallyPathConnectedSpace_iff_crossingsIn`](../../../lean/TopologyByExample/Theorems/Crossing/Criterion.lean)
applies to any open $V$ in $X$. It says that $V$ is locally path
connected exactly when, in each connected open $U$ contained in $V$,
any two nonempty open subsets of $U$ meet a common connected
second-countable subspace of $U$. The case $V=X$ is
`locallyPathConnectedSpace_iff_crossings`.

The [earlier argument](../../collective-separation.md) obtains the
criterion from uniform separation. For the direct proof, fix the
two points to be joined and construct one countable family of
coordinates. Whenever a triple of open sets in the construction
requires a crossing, include countably many tests making every
point of a chosen witness a singleton fibre. Also isolate the two
endpoints. In the resulting metrizable quotient the singleton locus
is a $G_\delta$ by open colouring. Inside the image of $U$, every
connected basic open set meets this locus in a nonempty connected
set by the choice of witnesses. Thus the trace is dense and locally
connected. A separation of the trace would separate the image of
$U$, since every point has a basic neighbourhood whose trace lies
entirely on one side. The trace is also completely metrizable, so we
can join the projected endpoints in it and lift the path. This proof
uses no separability assumption on $X$.

## 3. Suslinian fibres under OCA and $\mathsf{MA}_{\aleph_1}$

[`locallyPathConnectedSpace_of_suslinian_fibres`](../../../lean/TopologyByExample/Theorems/Crossing/Suslinian.lean)
proves [§4 of the lift argument](../../compact-lifts-and-crossings.md).
It suffices to have a continuous map into a metrizable space such
that no fibre contains an uncountable family of pairwise disjoint
nondegenerate subcontinua. The original fibres can be disconnected.
The same file gives the corollary under PFA.

Refine the map to a monotone projection. Martin's axiom enters in
[`secondCountable_of_suslinian`](../../../lean/TopologyByExample/Theorems/Crossing/SuslinianFibres.lean),
which gives second countability of its fibres. Open colouring supplies
countably many overlaps of images of disjoint closed sets covering
the nontrivial fibres' centres. A height function separating the two
closed sets takes every intermediate value over the overlap. After a
further monotone refinement detecting height, at most countably many
heights over each centre can carry nontrivial refined fibres.

The key simplification is to allow several heights over a centre.
By [`exists_compact_of_dense_sections`](../../../lean/TopologyByExample/Theorems/Crossing/HeightSelection.lean),
a $G_\delta$ in a product of two nonempty compact Hausdorff spaces
with dense vertical sections contains a compact subset projecting
onto the entire first factor. Apply this to the good heights.
Pulling the compact subset back gives a compact second-countable
set meeting every fibre over the overlap. This works on the whole
quotient without choosing a special path first.

The existence of a map with the required fibre property remains an
extra hypothesis. These results leave the general question open.

## Verification

The Lean tree at `f81d04796` is `e9fa78ff7bab67deabfaf9a966bb2b43a1f09d55`.
The full `lake build --wfail` passed. Environment lint passed using
`lake lint -- --no-build` on the library, open problem and study
certificate roots and `lake env python3 ../tools/lean_solution_lint.py`
for the solution batches. The catalogue checker audited all 32 added
public declarations for standard axioms. OCA, Martin's axiom and PFA
are explicit hypotheses where used. The award check passed for all
7,002 records. With test tree `ab2508702` and content tree `6118d892b`,
`uv run pytest` passed 2,077 tests including the strict site build.
Two optional tests were skipped and four warnings concerned Python's
`fork` in the finite poset tools. Local logs are in `work/crossings-*.log`.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
