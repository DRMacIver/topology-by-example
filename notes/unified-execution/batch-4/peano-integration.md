# T09 Peano parcel integration

The parcel proves the full Hahn–Mazurkiewicz characterization for a Hausdorff
space: it is a continuous image of [0,1] if and only if it is nonempty, compact,
metrizable, connected and locally connected. The forward construction is an
actual continuous surjection, transported from the ternary Cantor set and
extended over every complementary interval. No extension, map, or modulus is
assumed as an unproved constructor field.

## Canonical module map

| Worker module | Canonical destination |
|---|---|
| `Wip.A3PeanoSmallPaths` | `Theorems.UniformSmallPaths` |
| `Wip.A3PeanoIntervalGaps` | `Theorems.IntervalGaps` |
| `Wip.A3PeanoExtension` | `Theorems.IntervalPathExtension` |
| `Wip.A3PeanoSurjection` | `Theorems.HahnMazurkiewicz` |

Namespaces remain `TopologyByExample.Peano`, with the interval-subset lemmas
under `TopologyByExample.Peano.IntervalClosedSet`. The first three modules are
independent of the canonical continuum examples. Only the final module imports
the existing complete/local-connectedness, Hausdorff compact-image and path/arc
theory. None imports any S21/S22 worker file, so those promotions can proceed
independently.

The six theorem pages are promoted. No space, property,
operator, axiom, slice or bibliography entry is added. General theorem records
preserve the exact declared nonemptiness conditions. The arc-connectedness
specialization also handles the empty case; the open-subset local-arc result
does not require connectedness of the ambient compact space.

The generated `Wip.A3PeanoContentCheck` is scratch evidence only. The ignored
handback stores its source and hash. Regenerate the canonical combined checks
once in the next integrated batch.

## Source correspondence

Nadler 7.5–7.7, pp. 105–107, and 8.11–8.18, pp. 125–128, were read directly,
as were 8.23–8.25, pp. 130–131. The printed interval-surjection theorem is
8.14; 8.18 supplies its converse characterization. The directly checked
8.25 statement includes every open subset of a Peano continuum, and that
exact scope is explicit in the final module and the staged page.

The construction uses a different checked route from the printed finite
Peano-subcontinuum/multifunction proof: existing complete local-connectedness
provides local path connectedness; compactness yields a single uniformly
shrinking family of paths; these paths extend a Cantor surjection over gaps.
The canonical HausdorffPathImage compact-surjection theorem supplies second
countability in the converse, so no duplicate countable-basis proof was added.
PathToArc and LocalArcBasics provide the arc and local-arc consequences.

The Hausdorff–Alexandroff ingredient is the pinned primary Mathlib declaration,
transported through its ternary Cantor-set homeomorphism. The staged proof also
gives the directly checked nested finite-partition proof of the same statement
in original wording. No code was copied or adapted from Mathlib; declarations
are imported and reused.

## Validation and continuation

The single scratch validation passed with no notices, and the actual generator
produced 1,888 lines for the six changed theorem records. Its endpoint build
and one focused four-module lint are the worker finishing checks. The coordinator independently checked every proof module and reader page
before canonical promotion; see `peano-review.md`. All four canonical modules
now build and lint. The combined batch gate follows integration.

T10, S23, S24 and Miller retain all their construction obligations. Completing
T09 does not establish any of those separate examples or representation results.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
