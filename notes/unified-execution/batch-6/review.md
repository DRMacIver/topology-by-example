# Sixth-batch integration and verification

S23, T07, T12 and the remaining T27 obligation are integrated and independently
reviewed. The canonical tree has 273 spaces and 987 theorem records. Of 15,561
main-property cells, 15,545 are Lean-backed, including 81 independent values;
the remaining sixteen are researched questions. No unexplained cells or source
discrepancies are introduced. The [batch research note](research.md) and separate
proof/source reviews give the exact construction and hypothesis boundaries.

## Deduplication and publication

Forty-five new handwritten modules supply the complete parcels. Three existing
modules change: the continuum-power normality theorem specializes arbitrary
Stone nonnormality, the plane perfectness theorem specializes the full
finite-power result, and the pointed-clopen helper now exposes its more general
fibre-neighbourhood hypothesis for the puncture proof. Public endpoints remain
available. The reciprocal-distance discrete-subspace construction is retained
because it proves a different published result. A one-piece linear-cover
constructor is relocated into its generic module without copying its proof.

The eighteen new theorem pages, one new space with its complete profile and
three existing reader updates all passed independent mathematical checks.
The saved strict publishing output was inspected for the continuum, the CH
puncture theorem, the exact metric-product criterion and the countable
Sorgenfrey-power theorem. Their statements and canonical proof links are
present. The full Python suite also checks all site and Lean links. No separate
site build was repeated for this inspection.

Eighty-five completed worker source, reader and scratch files were archived
with matching SHA-256 hashes after successful canonical verification. Active
S24, C3, G1 and coordinator D1 work remains outside the canonical library.
No active Wip module imports an archived implementation. The worker notebooks
and frozen handbacks remain recoverable under ignored work files; the tracked
research and independent reviews carry the durable source correspondence.

## Combined gate

The frozen-input manifest covers 5,172 canonical source, data, generator,
test and configuration files, including generated assertions and the pinned
Lean/Mathlib dependencies. All hashes remained unchanged through verification.

| Check | Result | Elapsed time |
| --- | --- | --- |
| Structural, full prose and reader-link preflight | 3,875 records, no issues | 3.968 s |
| Product/puncture canonical endpoints after factoring | Passed without warnings | 10.467 s |
| Canonical assertion generation | Passed | 6.897 s |
| Clean own-library `lake build --wfail` | Passed without errors or warnings, 20,071 jobs | 233.475 s |
| Full `lake lint` | Passed | 18.164 s |
| Full pytest, including source/content/generator and publishing checks | All 727 passed | 269.29 s, 270.513 s process |

The expensive steps ran once for the integrated batch. The clean build deleted
only the project's own output and kept Mathlib's cache. The last continuum
promotion used the clean gate directly rather than a redundant preceding
canonical build. Worker focused builds resumed as soon as clean build and lint
released the shared lock, while Python validation continued independently.

The two real publishing fixtures account for 56.55 and 56.05 seconds of pytest;
the real frontier check takes 36.22 seconds and the full remaining-space
invariants 13.38 seconds. These are intentional integration checks, not commands
to repeat between lemmas. The existing validation matrix continues to reserve
them for substantial canonical batches.

The new continuum has the same full 57-property profile as the pseudo-arc.
All eighteen new theorem records are general statements rather than new
deduction rules. The previous 418–1,077 study certificate therefore remains
the recorded checked result at its fifth-checkpoint inputs. This batch does not
claim that its changed input digest matches that old verification record,
and does not recompile the thirteen-minute certificate merely for equivalent
profiles or proof factoring. Further research and actual publication of the
28-property study remain outstanding.

## Asynchronous continuation

Both workflows for the preceding checkpoint `3ff27af0` passed at the last
observation: [Checks](https://github.com/DRMacIver/topology-by-example/actions/runs/46775620931)
and [Pages](https://github.com/DRMacIver/topology-by-example/actions/runs/46775620960).
The goal continued during those runs. The next checkpoint's workflows are
follow-up evidence; they do not delay the next parcels after local verification.

Workers continue the full universal-dendrite construction, conditional/small
Dowker constructions and cardinal/order theory. The coordinator's D1 parcel
audits the existing Vaughan example for S33 and constructs van Douwen's basic
ZFC compact Fréchet example for S10. Its MAD slicing uses the existing maximal
almost-disjoint family and almost-inclusion interfaces. Miller, the full later
forcing/cardinal programme including p=t, the other D constructions and the
exact study completion contract remain active.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
