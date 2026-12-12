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

## Closing the theory and testing conjectures

The [guide](../docs/theory-pipeline.md#ask-what-would-change) gives commands
for repeating the search. The underlying content, solution records and
catalogue have the same fingerprints as the preceding experiment.

### What changed the result

A search by exact conclusion, followed by Lean checking, found 13 catalogue
answers outside the current solution records. Several of these are alternative
CW proofs whose credit was deliberately reserved for earlier work. We used
the declarations as mathematical inputs and left the records alone. Together
with recorded disproofs, they supplied 17 checked exclusions of existence
profiles. All 87 proposed rules passed, and 32 individually added information
to the canonical theory.

The 11,816 active profile goals comprised 11,620 study rows and 196 catalogue
questions. We also evaluated 18 open named cells. Another 232 unrecorded
catalogue questions participate via links alone. The remaining 3,903 were
outside both the active link graph and the profile model.

The search compared 1,044 named or existential sources and 5,449 distinct
additional study constructions. Reusing constructions across studies
increased full matches from 17 to 33. For instance, the sum of the rationals
and the cofinite natural numbers realizes homeomorphism profile
`00000000001101001000000`. The 922 additional signed facts on the first
1,044 sources include 212 inputs from named cells, 519 further named facts
and 191 facts on existential witnesses. We do not count every intermediate
fact about an expression in these totals.

| Study | Exclusions | Matches |
| --- | ---: | ---: |
| Compact connected CW complexes | 734 | 2 |
| Homeomorphism groups | 228 | 14 |
| Polish spaces | 26 | 2 |
| Other properties | 0 | 11 |
| Non-Hausdorff topology and domain theory | 0 | 4 |

All 1,021 answers in this comparison are study consequences. No unanswered
catalogue problem acquired an unconditional solution. The generated proofs
are review material. Integrating a study exclusion requires checking the
study's own universe and assumption policy, especially for obstructions
proved on small carriers.

### Which proof would help?

The link library has 311 implications and 10 incompatible or exhaustive
pairs, including 139 implications obtained by profile reasoning. Of the
194 structural or explicit candidates, Lean accepted 182. The refreshed
index has 536 directed signed consequences among 336 unanswered questions,
with five pairs of equivalent or opposite statements. A witness for
TBE-OP-5013 would settle six further questions. A negative answer to
TBE-OP-5003 has 43 outgoing consequences, but there are conditional
witnesses, for instance the connected Fedorchuk compactum under diamond.
The ranking discounts this direction as a strategy for a ZFC disproof.

With unconditional examples alone, the leading exclusion would have
ruled out a compact completely normal space failing sequential compactness.
The same conditional example vetoes this suggestion. Screening 511
conditional profiles removed all six leading candidates of that first run.
The highest remaining score was the conjecture that every completely
normal Corson compactum is hereditarily paracompact. Lean checked the
conditional implication to each of 26 negative answers. The matching 26
study rows repeat the catalogue targets. Neither the search nor the
conditional proofs establish the conjecture or its status in the literature.

Closing each one-fact proposal before scoring it found 52 further
source–target pairs. For example, a perfectly normal witness of TBE-OP-5322
would answer six catalogue questions and, after propagation, realize the
other-properties pattern `11111111100100001011011111`. A separate MiniSat
run checked all 383 retained obligations against the open profiles. It
also added each of the twelve ranked conjectures as a clause, checked
the predicted catalogue exclusions and tested all 7,004 screened profiles
for compatibility, totalling 84,048 checks of possible counterexamples.

### Validation

A cold run and a cached run agreed on all source profiles, changes relative
to the canonical theory, 988 exclusions, 33 witnesses and generated proof
digests. Each audit compared 1,920,758 queries with an independent cold
solver pass. In the cached run the three profile searches reused 71,290,
68,143 and 152,047 queries respectively, with zero fresh solves in those
passes. Ranking and Lean replay still run. All 759 certificate records
matched the generated files, including 55 implications conditional on
conjectures. A separate comparison matched the source, property and sign
of every predicted gain and the exact sets of excluded and witnessed rows.

The comparison used the mathematical inputs at `32f038cbb` (Lean
`b2cde45a`). After regenerating the links with the additional disproofs
and including indirect gains in the obligation score, we verified
`e79512af1` (Lean `bdd74e6d`, Python source `52fa9d64`). Regeneration
reproduced the link module byte for byte. The warning-free build completed
29,990 jobs. Lint passed on the root and links module. The full suite passed
1,634 tests with the optional π-Base clone check skipped.

## How far partial understanding gets us

At `3b59270d1` the default guide had [3,903 opaque IDs](theory-cohort.txt).
Running `uv run tools/theory_pipeline.py update --audit --strict` at
`875c52b25` reproduced the pilot's 316 signed profiles and all 1,106
directed obligations (including reverse directions of equivalences).
The comparison checked signs, endpoints, original declarations, file digests
and axiom checks. Every one of the pilot's 384 IDs survived.

| Evidence on that fixed population | Distinct IDs |
| --- | ---: |
| Exact existential descriptions of witnesses or counterexamples | 354 |
| Endpoints of checked transfers | 192 |
| Either of the above | 445 |
| Necessary conditions, possibly overlapping those endpoints | 1,340 |
| Any of the above | 1,704 |
| Still outside | 2,199 |

To repeat the count, read `cohort` in `transfers.json`. There are 3,141
checked reductions including 1,209 profile transfers, 49 reductions of
compound statements, 178 parameter transfers and 11 identities. Of the
projections, 161 retain a compatible group structure and 11 require an
extra assumption. The dictionary and construction rules have another
20 and 27 certificates respectively.

Intersect each list in `guidance.json` under `coverage` with the cohort for
the default view. Among 3,380 Type A questions, 193 now have exact
counterexample searches, 112 have exact positive searches, six have links
alone and 1,168 have necessary conditions. This gives 1,479 distinct ZFC
questions with some support. Of the 125 Type B questions, four have links
between conditional statements. Of the 398 Type C questions, 166 have
model-level support. The 2,254 opaque in this view include 55 with evidence
outside the default scope. A witness satisfying a projected condition
alone earns no answer.

For example, disproving 1339 would also answer eight other classes.
Proving 4532 would answer six. Run `uv run tools/theory_guide.py --problem
TBE-OP-1339` to inspect the paths. The conjecture that every biconnected
space has a countable dispersion set would answer 4853 and 4858. The run
checked 18 direct applications of hypothetical lemmas. None of the 3,903
questions acquired an unconditional solution. The wider study search
retained 33 matching witnesses and 988 SAT exclusions across 11,816 active
goals. These figures include existing results of the previous search.

The remaining 2,199 split by syntactic shape into 658 without a leading
type binder, 516 algebraic, 415 with several types, 289 with a complex
single prefix, 173 with other types, 92 metric and 56 guarded. These are
search hints. In particular a closed formula can still expose useful
substatements. Further work could index maps by both endpoints and retain
the chosen operations in comparisons between groups. Keep specialist
combinatorics and forcing accessible by search and explicit links.

Lean checked 3,910 declarations without rejection. The cold audit agreed
on 1,920,758 queries. The Python suite passed 1,650 tests with the optional
π-Base checkout test skipped (source tree `d9a6898d`). The Lean tree
`bdd74e6d` is identical to the verified build above.

### Expanded studies at 05d910193

On the 6,216-question catalogue the leading obstruction was

> If the action of the full homeomorphism group has finitely many orbits
> and every homeomorphism has finite order, the group is countable.

Under this hypothesis Lean checked negative answers to 113 distinct Type A
questions, starting with 6024. Run `uv run tools/theory_guide.py --rank
conjectures --limit 1` after a strict update. The first entry lists the
targets and the certificate for each in `proofs/Conjectures.lean`. The
search found witnesses to each two-literal subset of the forbidden triple
in 5084, 5015 and 4986. The hypothesis remains a research lead. The score
reflects the many related profiles in this catalogue.

All 1,106 pilot obligations replayed. Two pilot translations had left the
active set because the repository had acquired proofs for
[4885](../data/open-problems/solutions/TBE-OP-4885.yaml) and
[4889](../data/open-problems/solutions/TBE-OP-4889.yaml).
Both were checked on the original inputs. Four other baseline IDs had
also gained solution records (0879, 1414, 3567 and 3568). This leaves 3,897
active baseline questions. Of these, 352 have exact translations, 193 have
links, 443 have at least one of the two, and 1,702 have some checked
evidence including projections. That leaves 2,195 active IDs without a
reduction. The default view supports 1,477 Type A questions and four
Type B questions, with another 166 in the model view only. No new
unconditional catalogue answer followed.

The wider search saw 5,738 constructions, 32 study witnesses and 760 SAT
exclusions among 10,412 active goals. The cold solver agreed on 2,013,434
queries. All 4,735 proposed declarations passed Lean, including 1,047
applications conditional on conjectures. The combined study manifests
preserved all 6,453 selected witness recipes from `0acc13a64` and eliminated
seven more homeomorphism profiles and four more in Other Properties.

Verification used Lean tree `1f0f8678` and Python tree `dfb0c2a6`.
The warning-free build completed 30,370 jobs. Lint passed on the library
root, Core and the changed handwritten modules. The Python suite passed
1,661 tests with the optional π-Base clone check skipped. These measurements
precede the subsequent Hilbert–Smith solution records for 0028 and 0114
and the difficulty metadata migration. Neither ID had a reduction.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
