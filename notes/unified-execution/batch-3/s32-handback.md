# S32 handback

S32 is ready for canonical integration. It proves in ZFC the existence of a weak
P-point of the canonical Stone–Čech remainder which is not a P-point, and studies
the exact Nyikos deletion. The main profile has **56 proved values and one
researched normality question**. There are no unexplained cells or contradictions.
The conditional CH nonnormality theorem remains an explicit continuing B2/T27
obligation, as recorded in `s32-source-audit.md`; it is not published as proved.

## Lean package

The eleven handwritten files below are frozen. The first nine passed independent
mathematical review before the puncture work and have not changed since that
review. The coordinator has also read and approved the mathematics of the two
puncture modules. Suggested canonical destinations:

| Wip file | Destination under TopologyByExample |
|---|---|
| B2LinkedMatrix | Theorems/IndependentLinkedMatrix |
| B2RowMatrix | Theorems/LinkedRowFilter |
| B2LinkedFilters | Theorems/IndependentLinkedFilters |
| B2LinkedOK | Theorems/LinkedOKRefinement |
| B2LinkedSequences | Theorems/LinkedSequenceRequirements |
| B2LinkedRecursion | Theorems/LinkedFilterRecursion |
| B2OKUltrafilter | Theorems/OKUltrafilters |
| B2OKPoints | Theorems/OKPoints |
| B2WeakPPoint | Theorems/WeakPPoints |
| B2RemainderCopies | Theorems/StoneCechRemainderCopies |
| B2WeakPDeletion | Spaces/WeakPPointDeletion |

The endpoint is `SpecialPoints.exists_weakPPoint_not_pPoint`; the chosen point is
`SpecialPoints.weakNonPPoint`. The construction explicitly realizes the linked
matrix on a countable set, retains a row-filter obstruction to P-points, performs
the continuum recursion, and transports the resulting ultrafilter to the
canonical remainder. There is no existence hypothesis standing in for the desired
point and no CH assumption. The recursion does not assume regularity of the
continuum. The generic linked-matrix, filter, OK and recursion machinery is kept
separate for later reuse.

`StoneCechRemainder.exists_isOpenEmbedding_punctured` supplies a clopen copy of the
whole remainder in every puncture. `WeakPPointDeletion.omegaBounded` and
`WeakPPointDeletion.exists_sigmaCompact_noncompact_closure` give the exact
boundedness distinction. The latter also yields `not_stronglyOmegaBounded`.
The profile proves local compactness, cardinality `2^c`, failure of compactness,
ccc, complete normality, extremal disconnectedness, scatteredness and sequential
compactness, with other cells supplied by existing implications.

The unused alternative-route `B2PPointsCCC` module was removed from Wip and kept
only in the ignored notebook. No retained module imports it.

## Records and sources

Promote `staging/spaces/weak-p-point-deletion/`, the theorem
`staging/theory/b2/theorems/weak-p-not-p-existence.md`, and the problem
`staging/theory/b2/problems/weak-p-point-deletion-normality.md`. Merge the two
bibliography records in `s32-bibliography.yaml`. The source audit records the
checked Brian–Verner independent-linked/OK mechanism and the direct row-filter
variant. Nyikos’s exact example is on manuscript p. 2, following Problem 2.
The updated Hart–van Mill survey concerns general puncture normality; the problem
explicitly says this does not establish open or independent status for our
particular chosen point. No source layer or crosswalk requires correction.

## Focused validation

All eleven handwritten modules built without warnings and all eleven passed
module-specific environment lint. The real content generator ran successfully
against a scratch copy of canonical content overlaid with this package (5.303 s),
with only the exact staged endpoint allowed through the Wip holding rule. The
resulting generated proof module built successfully (19 s). Its Wip copy has been
removed. The later normality prose/literature-search correction passed targeted
prose lint and did not change the generated proof inputs.

Logs, the generated module, profile report and SHA-256 fingerprints are retained
under the ignored `work/unified-execution/b2/` notebook. No broad build, full test
suite, cache clear or CI wait was run by this worker. The coordinator owns final
canonical import rewrites, regeneration and the integrated finishing gate.

This handback was written by Codex (OpenAI’s AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
