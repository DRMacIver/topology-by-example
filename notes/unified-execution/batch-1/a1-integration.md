# A1 integration map

## Proved endpoints and promotion

- Promote `Wip/A1ErdosDimension.lean` to `Spaces/ErdosDimension.lean` and use
  its module for `content/spaces/erdos-space/index.md`. It imports the previous
  profile. Copy `ordinary-results/` into that space's `results/` directory; link
  the dimension and sphere results in its description.
- Promote `Wip/DenseOpenRefinement.lean` and `Wip/RefinementSequence.lean` to
  `Theorems/`; promote `Wip/RefinedErdosInfinity.lean` to `Spaces/`, adjusting
  its two imports. Copy the staged refined space and `theorems/` pages into
  their canonical destinations and replace its Wip module reference.
- The refinement needs eight direct values: functionally Hausdorff, second
  countable, a dispersion point, metacompact, Baire, not semiregular, not
  pseudocompact, and not sigma-compact. All other main properties follow from
  the existing theory. In particular do not add the available continuum
  cardinality theorem as a redundant direct value.
- The staged general theorem `dense-gdelta-baire-subspace` uses the existing
  declaration `IsGδ.baireSpace_of_dense`; no duplicate proof is needed.

## Checked identification of the complete presentations

Primary source: Jan J. Dijkstra, *A Criterion for Erdős Spaces*, Proceedings
of the Edinburgh Mathematical Society **48** (2005), 595–601,
DOI `10.1017/S0013091504000823`.
[Publisher PDF](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/37384FF5D383E686DC96462367D57DE8/S0013091504000823a.pdf/criterion_for_erdas_spaces.pdf).

Apply the paper with `p = 2` and each coordinate alphabet equal to the same
set `A`. Corollary 2 (p. 598) gives positive dimension when zero is an
accumulation point of the coordinate-set limsup. Theorem 3 (p. 599, proof
through p. 600) identifies the resulting space with complete Erdős space
when each alphabet is closed and zero-dimensional and the resulting space
has positive dimension. The reciprocal presentation is explicitly identified
on p. 600.

| Hypothesis | Reciprocal alphabet | Dyadic alphabet |
| --- | --- | --- |
| Constant coordinate sets | `{0} ∪ {1/(n+1) : n ∈ ℕ}` | `{0} ∪ {2⁻ⁿ : n ∈ ℕ}` |
| Closed in the real line | A convergent sequence together with its limit | A convergent sequence together with its limit |
| Zero-dimensional | Countable real subspace; irrational endpoints give clopen interval bases | The same argument |
| Zero accumulates in the limsup | The positive sequence tends to zero; constant sets have limsup `A` | The same argument |
| Nonempty square-summable carrier | Contains the zero sequence | Contains the zero sequence |

Thus both presentations are homeomorphic to complete Erdős space. A
[direct homeomorphism](../../../lean/TopologyByExample/Spaces/CompleteErdosBridge/Dyadic.lean)
now identifies these presentations. It fixes zero and increases the norm
by at most a factor of two. Encoding each level by a finite set of positions
and grouping levels with the same dyadic rounding gives both the map and
its inverse. Hence the dyadic clopen unboundedness theorem also holds
for the reciprocal norm. Both carriers remain in use.

Add bibliography id `dijkstra-2005` with the metadata above and a locator
`Corollary 2 and Theorem 3, pp. 598–600` on the consolidated space page.
The source record belongs to the coordinator; no imported source layer changes.

## Reader-page and dependency migration

Retain `complete-erdos-space` as the canonical space id and
`TopologyByExample.CompleteErdos` as its Lean type. Add the dyadic presentation
to its definition, explicitly naming it `E_d` and defining its inherited norm
metric. Remove the duplicate `dyadic-erdos-space` value records only after the
following references have been migrated. Keep all dyadic Lean modules and
interfaces.

Move `dyadic-erdos-space/results/clopen-unbounded.md` to the consolidated
page, retaining the statement about `E_d` and the declaration
`TopologyByExample.CompleteErdosSpace.exists_norm_gt_of_isClopen`. A general
homeomorphism need not preserve norm-boundedness. Therefore this result must
not silently become a statement about the reciprocal norm. Ensure the
consolidated page's Lean module imports both its existing `ErdosProfile` and
`CompleteErdosTruncation`, so this result is available to generated checks.

| Affected content path | Required change |
| --- | --- |
| `spaces/complete-erdos-dispersion-space/index.md` | Define its input as the dyadic presentation `E_d` on the consolidated page; retain the displayed norm-based construction. |
| `spaces/complete-erdos-dispersion-space/second-countable.md` | Retarget the link to second countability; keep its claim about `E_d`. |
| `spaces/complete-erdos-dispersion-space/has-dispersion-point.md` | Retarget both the dyadic clopen-unbounded result and total-separation link. |
| `spaces/complete-erdos-dispersion-space/sigma-compact.md` | Retarget the non-sigma-compactness link. |
| `spaces/complete-erdos-dispersion-space/cardinality-c.md` | Retarget the continuum-cardinality link. |
| `spaces/erdos-norm-extension/index.md` | Define its input as the same dyadic `E_d`; retain its norm graph. |
| `spaces/erdos-norm-extension/totally-separated.md` | Retarget its dyadic bounded-clopen obstruction link. |
| `spaces/erdos-norm-extension/cardinality-c.md` | Retarget the continuum-cardinality link. |
| `space-groups.yaml` | Remove the duplicate id from the existing group. |

The two direct dependent spaces are `construction: base`, with no construction
argument id to replace. Their Lean types remain `TopologyByExample.ErdosNormExtension`
and `TopologyByExample.CompleteErdosInfinity`. The latter's collapsed and refined
descendants retain `TopologyByExample.CollapsedErdosInfinity` and
`TopologyByExample.RefinedErdosInfinity` respectively. No carrier substitution
or new formal homeomorphism is required for this editorial consolidation.

Dyadic Lean dependency chain:
`CompleteErdosSpace` → `CompleteErdosClopen` → `CompleteErdosBoundedClopen`
→ `CompleteErdosTruncation`; `CompleteErdosProperties` also imports the clopen
module. `ErdosNormExtension` and `CompleteErdosInfinity` import truncation;
`CompleteErdosInfinityProperties` imports the latter and the dyadic profile.
`CollapsedErdosInfinity` and `RefinedErdosInfinity` import the dispersion profile.
Preserve these names and definitions.

The repository-wide literal-id scan found no saved witness expression using
`dyadic-erdos-space`: in particular `depth-two-witnesses.txt` contains none,
and no slice witness or construction argument references it. Thus the list
of saved recipe ids requiring migration is empty. Recompute the study's
canonical witness inventory once during serial integration; do not rerun
the research searches. The historical mention in the study research note
records the earlier integration and should remain as history. Use the compiled catalogue verifier for the two presentations.

This integration note was written by Codex (OpenAI's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
The formalisation update was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
