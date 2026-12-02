# Seventh-batch integration and verification

S10, S33, T21 and T22 are integrated and independently reviewed. The canonical
tree has 274 spaces and 997 theorem records. Of 15,618 main-property cells,
15,602 are Lean-backed, including 81 independent values; the same sixteen
researched questions remain. The [research note](research.md) and separate
proof/source reviews record the exact construction and hypothesis boundaries.

The new van Douwen space uses the existing ZFC MAD existence proof and adds
its actual slicing and topology. Vaughan's primary construction is identified
with the existing entry and enriched, not duplicated. The full cardinal
bounds are proved by actual closing-off and binary-tree recursions, with raw
character, infinite-inflated Lindelöf degree, nonemptiness where needed and
singular-cardinal cases explicitly checked. No new axiom is introduced.

## Combined verification

A frozen manifest records 5,220 canonical source, data, test, generator and
configuration inputs, including generated assertions and the pinned Lean/Mathlib
dependencies. All hashes remained unchanged through verification. Afterwards,
only the Lean README's module inventory was extended; its before/after hashes
are recorded separately. Executable inputs remained identical.

| Check | Result | Elapsed time |
| --- | --- | --- |
| Structural, prose and relative-link preflight | 3,896 records, no issues | 4.175 s |
| Canonical assertion generation | Passed | 6.635 s |
| Clean own-library `lake build --wfail` | Passed without errors or warnings, 20,125 jobs | 231.614 s |
| Full `lake lint` | Passed | 25.473 s |
| Full pytest, including source/content/generator and strict/draft publishing | All 727 passed | 364.10 s, 364.696 s process |

Each expensive step ran once. The clean gate deletes only our library output,
preserving Mathlib's cache. Python ran concurrently because these tests neither
invoke Lean nor consume compiled outputs; workers continued source/proof work
and resumed endpoint builds after the shared Lean lock was released. The Python
timing is consequently not an isolated performance measurement. Its real
frontier check took 80.63 seconds and the two publishing fixtures 57.11 and
54.94 seconds. These remain batch integration checks, not development steps
to repeat between lemmas. No extra site build was run.

The saved strict publishing output was inspected for van Douwen, Vaughan,
Čech–Pospíšil, the Lindelöf–character bound and order refinement. Their correct
canonical proof links are present. The full suite verifies all site and Lean
links. Fifty-three completed worker source, reader, bibliography and scratch
files were archived with checked hashes; active A3, C3 and G2 work is preserved,
and no active Wip file imports an archived implementation. The canonical copies
match the reviewed source after the recorded import remapping.

The new space has the same 28-property pattern as existing witnesses, and the
ten new general theorem records add no deduction clauses. The checked
418–1,077 certificate remains recorded at its fifth-checkpoint inputs. No
matching digest or fresh classification is claimed for this batch, and the
large certificate is not recompiled for equivalent study inputs. Surviving
candidate research and publication of the seventh study remain outstanding.

## Continued work and CI

Both workflows for the preceding checkpoint `4e056431` passed at the last
observation: [Checks](https://github.com/DRMacIver/topology-by-example/actions/runs/46778001017)
and [Pages](https://github.com/DRMacIver/topology-by-example/actions/runs/46778000939).
The goal continued during those runs. This checkpoint's CI is asynchronous
follow-up, with its last observed status recorded honestly; no CI watch or
idle waiting is used after local verification.

Workers continue the universal dendrite/Miller, Dowker and T24/T26 parcels.
The coordinator's D2 parcel owns the actual strong S-space and its finite-power
results, reusing canonical ordinal and order-refinement theory and G2's
cardinal interfaces. All remaining D/G obligations, including full p=t, and
the exact study completion contract remain active.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
