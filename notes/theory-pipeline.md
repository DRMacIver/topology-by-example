# From the composition experiments to checked study results

The [pipeline guide](../docs/theory-pipeline.md) describes how to reproduce
discovery and how to read each kind of evidence. The
[original experiment](composition-experiments.md) used an earlier baseline.

## First integration

Starting with the seven sparse manifests on `9a05ddd56`, we removed the twelve
promoted implications from a scratch copy of the integrated theory and checked
that every old candidate was still consistent. We inserted just those twelve
clauses and compared the excluded set with the actual difference between
the old and regenerated manifests. Both directions agreed for every pattern.
Nine Lean implication proofs covered the 120 exclusions by containment of
their forbidden literals.

| Study | Earlier candidates | Current candidates | Removed |
| --- | ---: | ---: | ---: |
| Non-Hausdorff topology and domain theory | 1,768 | 1,700 | 68 |
| Homeomorphism groups | 4,655 | 4,607 | 48 |
| Other properties | 5,230 | 5,226 | 4 |

The other four candidate sets were unchanged. The experiment on `8a55e221`
had excluded 40 homeomorphism profiles. The later baseline has a different
theory. In particular, 14 exclusions in the present comparison use discreteness
of scattered spaces with open orbits, and 34 use countable dense homogeneity.

One implication accounts for 52 of the domain theory exclusions. A countable
core-compact Scott space is second countable. Four further profiles fall to
countability of first-countable Noetherian d-spaces. For twelve more, the
KC property gives uniqueness of sequential limits, which in the presence of
first countability implies the Hausdorff property.

The Polish study gained a witness using the existential proof of TBE-OP-5490.
All 31 signs and both ambient hypotheses hold on the same carrier. This brings
the count to 194 of 3,420. No extra named space or solution record was needed.

## Incremental discovery

With 12,214 active goals on the earlier tree `9ba697a9`, a second scan
reused all 72,784 baseline queries and 70,394 expanded queries. It made zero
fresh SAT calls in those passes. The named and existential proof records,
including the SHA-256 digests of the generated Lean files, were identical.
Lean still rechecked the applications. Nine signed facts in the first scan
had no proof from forward propagation, so we added a second attempt that
assumes the opposite sign and looks for a contradiction.

When the catalogue grew by 148 goals, both solver passes made exactly 148
fresh queries. The cold audit agreed on all 314,594 checks. Of 35 proposed
implications, eight came from signatures, fifteen from cardinal bounds
and twelve from maps. Ten added information to the solver.

On this input, seven refutation templates recovered all nine missing proofs.
Lean checked 472 certificates. The 633 additional signed facts on 230 sources
split into 212 facts from named-space solutions, 367 further consequences for
named spaces and 54 consequences for existential witnesses. We matched the
source, property and sign of each prediction against the certificates and
verified all file hashes. A single exclusion proof covers 76 candidate
profiles. A compact rationally acyclic CW complex with abelian fundamental
group has finite fundamental group. Fifteen further profiles have checked
named witnesses. These results remain in the discovery report for review.

## Reproduction inputs

The first 12,362-goal scan used the mathematical inputs at `c32537eb5`,
with Lean tree `86aad4de`, content tree
`e25c7c80`, solution tree `465f4c27` and catalogue blob `6fb22073`.
The ordinary library build checks the promoted implications, classifications
and witness. Discovery generates its own proof files under `work/theory/`.

After integrating compactness implying ω-boundedness and the updated
compact monograph, we reran the strict audit at `995d18d93` (Lean
`160e62f8`, content `773d306d`, same solution records and catalogue).
The expanded solver reused 60,593 queries and solved 8,707. The cold
audit agreed again. Although 208 source profiles acquired facts, the
gains over the baseline, study matches, exclusions and reconstructed
proof records were unchanged.

The warning-free build completed 27,708 jobs. Lint covered the root,
the changed hand-written modules and an import bundle containing the solution
modules. The full Python run on the combined studies passed 1,618 tests and skipped
the optional π-Base clone check. Another 160 checks passed after integrating
the updated family and prose tests. A separate run of 47 focused tests included
a regression for a carrier
with an existing partial order. For construction proofs the preorder in
the order topology now comes explicitly from the quantified complete linear
order. On the double arrow, the proof can supply the order and its topology
directly. The five affected monographs also built locally.

## Embeddings, continuous images and cardinal inequalities

The next scan used the mathematical inputs at `17f616762` and the index at
`f363889fd` (Lean `27133f68`, content `39997fd3`, solutions `9be256c3`,
catalogue `8ba9d1c9`). Repeating the twelve-clause comparison after integrating
the updated studies gave exactly the same 120 exclusions. The Polish study
now uses the named sum of the real line and the discrete natural numbers
for the profile of TBE-OP-5490. We still check that the existential proof
can supply the ambient assumptions and all 31 signs.

Lean checked all 70 applications, comprising 12 from signatures, 23 from maps
and 35 from cardinal inequalities. The index now respects a local
`omit [PreconnectedSpace X] in` in the CW complex proof. Without it the
proposed application had an extra argument and Lean rejected it.

Of the 58 map and cardinal rules, nine individually extend the canonical
implications. Two were already available to discovery. To measure the other
seven, we kept the same harvested signatures, certified space facts and
study manifests in every run. We included the earlier map and cardinal
rules in the baseline and recomputed the source profiles for each group.

| Extra rules | Profiles gaining facts | Additional signed facts |
| --- | ---: | ---: |
| Four embedding rules | 36 | 54 |
| One continuous image rule | 46 | 88 |
| Two cardinal rules | 44 | 52 |
| All seven together | 95 | 145 |

The groups overlap. The combined gain splits into 70 facts on 53 named
spaces and 75 on 42 existential witnesses. For example, the half-disc
gains both failure of hereditary separability and a weight bound of the
continuum. The seven rules gave no additional exclusions or complete
matches among the active goals.

For comparison, the entire pipeline against the canonical baseline gained
778 signed facts across 313 profiles. These comprise 210 certified inputs,
433 further facts on named spaces and 135 on existential witnesses. The
11,827 goals yielded 430 exclusions and 15 matches. All 317,293 cold
checks agreed. We verified the file hashes for all 598 certificates and
matched each predicted fact, exclusion and witness to a checked proof.
These outputs are available for review without changing the published grid.

The warning-free build completed 29,988 jobs. The root and both added
modules passed lint. The Python suite passed 1,624 tests with the optional
π-Base clone check skipped.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
