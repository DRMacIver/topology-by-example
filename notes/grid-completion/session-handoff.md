# Inventory session checkpoint, 2026-12-01

Historical execution record. Current scope, ownership and scheduling are in the
[unified plan](../../plans/unified-completion.md); earlier pause/worktree restrictions and counts below
belong to their recorded checkpoints. Promoted staging/Wip copies have been removed;
use canonical implementations and the [integration review](../unified-integration/review.md).

Status: paused at the owner's request. Resume in a dedicated worktree in a new
session. This checkpoint preserves unfinished work; it does not promote it to
published mathematics. All workers were interrupted before checkpointing.

## Scope and published baseline

Finish all 61 book chart columns for the union of existing, book, and pinned
π-Base spaces. Additional π-Base properties are outside scope. Entries need Lean
proofs; unresolved questions require honest literature checks and recorded open
problems. Known results awaiting formalisation are not open mathematical problems.

The last fully verified published checkpoint is `eb22ed2`: 231 spaces, 785
theorems, 57 main and 21 secondary properties representing the 61 columns.
There are 13,167 main cells: 6,415 true, 6,678 false, 67 independent, and seven
explained open; 76 source differences. Twenty concrete π-Base spaces remain,
as well as unfinished accounts of some generic book examples and collections.
Use the inventory tools and book coverage notes to recalculate the actual scope.

That checkpoint passed a clean library build (19,237 jobs), lint, 665 Python
tests, both generator checks, content validation, and a strict 1,550-page site
build. Checks run 46667337366 and Pages run 46667338084 both succeeded.
Published content and library imports have not changed since that checkpoint.

## Preservation and cleanup

`session-checkpoint-files.csv` lists every previously untracked file preserved
by this checkpoint, with a digest and possible canonical counterpart. There are
1,066 such files, including 95 Lean modules. Many are retained worker copies of
already integrated work. They are deliberately preserved because later Wip
proofs can still import them, and some contain useful research or alternative
proofs. A matching filename is not proof of equivalence. Do not promote all of
staging or delete Wip wholesale. Prefer the canonical copy where it exists,
compare differences, and migrate dependencies before removing historical copies.

The other session's already tracked literature-mining and P-space work is left
untouched. No reference copies, local reference filenames, scratch directories,
build products, credentials, or generated site files are included. Local scratch
notes remain available in the original checkout but are not needed to locate the
active parcels below. Do not run old integration scripts blindly: several have
already been applied.

## Ready or nearly ready parcels

* **Tangora (S000130, book 133):** Wip `Tangora`, `TangoraConnected`,
  `TangoraProperties`; staged `tangora-connected-space`. Exact dyadic/other
  rational/irrational construction. All main columns resolved, no new source
  pins. Worker generated check passed; independent source, Lean, and prose
  review passed. Ready for serial integration and full checkpoint validation.
* **Generic Luzin set (S000148):** Wip `LuzinGeneric`,
  `LuzinGenericRecursion`, `LuzinRealSubsets`, `GenericLuzinSpace`; staged
  `generic-luzin-set`. Literal CH recursion with dense rational seed, persistent
  finite-subset covers, and diagonal selection. All main columns resolved;
  worker generated check passed. Root independently read all Lean and prose.
  The cited preprint Theorem 2.12, pp. 14–15, was checked against the recursion:
  the seed makes density explicit, and forbidden closed nowhere-dense sets
  replace their dense open complements. The staged selection statement is
  precisely for countable ambient-open arrays, matching Lean. No new property
  column or unconditional existence claim is introduced. Ready for integration.
* **Book 32, item 9, fourteen-set theorem:** Wip `ClosureComplementWords`,
  `ClosureComplementSubsets`, `FourteenRealSubsets`; staged theory
  `fourteen-real-subsets`. Exact reachability and cardinality 14, including all
  closure/interior formulas, compiled and passed the worker's generated check.
  Independent full mathematical/prose review is still needed.
* **Four finite-sum rows:** Wip `FiniteRealIntervalSums`, `RealRaySums`;
  staged `three-real-lines`, `two-closed-intervals`, `three-closed-intervals`,
  `four-real-lines`, plus theory `book32-finite-sums`. Seven exact source-set
  identifications, all main columns resolved, scratch 235-space generated check
  passed, unchanged source pins. Independent full review remains.
* **Other closed-ray sums:** `ClosedRealRaySums` compiles, but its further rows
  have not been staged or integrated. Keep separate from the preceding parcel.

## Unfinished proof work

**Original fourteen-set example and complement.** `ClosureComplementChart`
uses frozen aliases `OriginalSpace` and `ComplementSpace`. The original includes
positive reciprocals, the isolated point 9/2, rational points in [7,8), the open
intervals (2,3), (3,4), and [5,6]. In particular 7 is present. Proved: original
sigma-compact; complement G-delta and completely metrizable; both second
countable, disconnected, containing nonconstant paths, and of continuum size.
Remaining direct obstructions: original not completely metrizable, not weakly
locally compact, not locally connected; complement not sigma-compact and not
locally connected. The rational piece is a closed countable crowded obstruction;
a closed irrational interval should obstruct complement sigma-compactness.
Second category can follow from isolated points (9/2 in original, 3 in its
complement). Add explicit nonempty/nontrivial witnesses and derive the rest of
the chart. Do not replace these embedded subsets with profile-compatible spaces.

**Bernstein connected set (S000121, book 124).** `BernsteinRecursion` and
`BernsteinPlane` implement the actual continuum-length paired choice from all
nondegenerate closed connected plane subsets, without CH. Enumeration, fresh
pairs, hits on both sides, and continuum cardinality are proved. Connectedness
still needs the planar separator theorem: a closed separator of the plane
contains a nondegenerate closed connected subset. It is not an axiom or a proved
result here. See staged `bernstein-connected` research. Choice-dependent cells
need care: restricting choices to a dense meagre set meeting every continuum in
continuum many points is a possible specialization, not yet established.
Miller's biconnected example (S000128/book 131) remains subsequent work;
check the original source's CH hypothesis rather than the compressed book alone.

**Bing and Michael (S000136/S000137, book 142–143).** `BingExampleG`,
`BingSeparation`, `BingCylinders`, `BingCoverObstructions`, `BingPositiveCovers`.
Actual characteristic-function cube, principal evaluations, and finite-support
subspace. During shutdown the final module's interrupted Lean API/coercion
errors were repaired: countable paracompactness of Bing and metacompactness of
Michael now compile without warnings. Earlier modules include a proof that
Michael is perfectly normal, potentially contradicting the pinned negative
source value. Independently review the actual construction, proof, and chart
mark before adding any difference pin. Full rows and exposition remain pending.
Do not describe this discrepancy as confirmed merely because the proof compiles.

## Shutdown validation and next session

A targeted build of all active endpoint modules was run with `--wfail`.
Its only initial failure was `BingPositiveCovers`; the subsequent repaired build
passed. The other endpoints were BernsteinPlane, BingCoverObstructions,
ClosedRealRaySums, ClosureComplementChart, GenericLuzinSpace, TangoraProperties,
FiniteRealIntervalSums, RealRaySums, and FourteenRealSubsets. Content validation
was rerun and passed. Historical Wip copies are not all revalidated against
current canonical APIs. This is a local preservation checkpoint, not a new
published checkpoint or a claim that unfinished rows are complete.

Start the new session from this commit in a dedicated worktree. Read AGENTS,
ROADMAP, full-inventory, this handoff, and the book coverage audits. Review and
integrate ready parcels serially; complete the missing rows and source accounts.
Run a clean library build, lint, full Python tests, generator checks, content
validation, and strict site build before the next publication checkpoint.
No further goal work should run in this session.

This note was written by Codex (OpenAI's AI model), working under the direction
of David R. MacIver, who reviews it and is responsible for it.
