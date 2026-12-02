# Roadmap: current state and outstanding work

Maintained 2 December 2026. Read this after `AGENTS.md`. The current scope,
priorities, dependency order and worker ownership are in the
[unified completion plan](../plans/unified-completion.md).

## Current state

The three previous sessions are merged at `5ad486d9`. The integration review
removes superseded staging/Wip copies, consolidates duplicate general proofs,
fixes scratch certificate generation and replaces the three execution queues
with one. See [review and verification](unified-integration/review.md).

Fresh canonical counts at that baseline:

| Item | Count |
| --- | --- |
| Spaces | 263 |
| Properties | 57 main, representing all 61 book columns; 23 secondary |
| Main cells | 14,991: 14,976 Lean-backed, 15 documented questions |
| Theorem records | 885 |
| Operators / axioms / published studies | 6 / 6 / 6 |
| Pinned source differences | 78 |

The tools are authoritative: `content check`, `remaining --all` and the shared
study inventory. Historical counts in earlier notes belong to their checkpoints.
The 28-property study is not yet a published seventh study. Its fifth-batch
Lean certificate proves **418–1,077**, with all witness rows, candidate
coverage and classification checked. The shared inventory has 418 witnessed
patterns, 95 canonical minimal unresolved triples and 94 source-assisted
triples. The [batch review](unified-execution/batch-5/review.md) records the
frozen evidence. Missing witnesses are not automatically open problems.

## One programme, one coordinator

The owner's current request replaces three independent sessions with one goal
session and substantial parallel subagent parcels. Review and integration are
complete; the owner has now requested execution through completion of all three
workstreams. [Batch 1](unified-execution/batch-1/research.md) starts A1, B1 and F1.
The mathematical programme remains active until all three contracts are met.

The union preserves:

- Remaining book constructions (pseudo-arc and Miller), exact real-line/metric
  illustrations, general order/Stone–Čech accounts and source-coverage audit.
- Every S01–S34 and T01–T27 literature requirement, including hard conditional
  and cardinal packages; completed material is credited, not reconstructed.
- The exact 28-property study, researched unresolved/conditional questions,
  Lean-checked classification and a usable publication path.

The Erdős/refinement and Novák/compactification parcels are integrated: S20,
S27, T06 and T14 are discharged, with 263 spaces and 895 theorem records. The
dyadic and reciprocal complete Erdős reader pages are consolidated with both
Lean models preserved. Active worker lanes are **further continua and Miller prerequisites**,
**ultrafilter compactifications**, and **realcompactification and covering theory**.
The sparse publication implementation is complete; its actual 28-property
classification and registration remain F2 work.
[Batch 2](unified-execution/batch-2/research.md) integrates S26, T16 and T25
and completes the finite book illustrations and general order account, bringing
the library to 264 spaces and 904 theorem records. The [plan](../plans/unified-completion.md) gives the full dependency and
scope tables. One coordinator owns shared interfaces, integration, inventory
refresh and a single finishing gate per batch; workers use focused checks.
[Batch 3](unified-execution/batch-3/research.md) has promoted the reviewed
pseudo-arc/inverse-limit, weak-P-point deletion and Rudin packages: 267 spaces
and 916 theorems in the verified third checkpoint. S11,
S32, S09 and T08 are discharged there. The main grid has sixteen documented
questions, including the newly researched puncture normality question; Rudin
adds two independently variable cardinal comparisons with checked consistency
references. The original Miller proof has been read in full and its separate
construction requirements are recorded; formalization continues in A3.
[Batch 4](unified-execution/batch-4/research.md) now promotes the bucket-handle,
dyadic solenoid and exact Rudin realcompactification, with T09, the full CH
Parovičenko characterization, and the remaining Example 110 zero-set account.
Its independent reviews and combined preflight pass: 270 spaces and 940 theorem
records, with the same sixteen researched main-property questions. The single
combined finishing gate passed, including all 727 tests and both site variants. Both CI workflows for the third checkpoint
passed asynchronously. The active worker lanes now continue standard dendrite
and arc-like constructions, CH puncture nonnormality, and Bing H/metrization.
[Batch 5](unified-execution/batch-5/research.md) now integrates the uniform
corkscrew cone, full standard dendrite and arc-like theory, CH P-point
homogeneity, and Bing H/metrization: 272 spaces and 969 theorem records.
Independent reviews and the combined 3,846-record preflight pass. The combined clean-library/lint gate and all 727 Python tests, including both
site variants, passed. The shared study certificate also passed. S05, T10 and
T11 are complete. The full Stone/Heath–Michael product package and universal
CH puncture theorem have independently reviewed handbacks ready for batch 6.
Active lanes now continue the arcless sine-insertion continuum, conditional
Dowker variants, and shared order/cardinal theory. The full G programme,
including the cofinality-spectrum route to p=t, retains its explicit prerequisites.
The plan now selects those gates by changed inputs: the fast Python selector is
`pytest -m 'not integration'`, full pytest already covers content/generators and
strict/draft site builds, and unchanged Lean inputs reuse prior clean evidence.
See the [check-cost investigation](python-performance.md#check-cost-and-cadence-follow-up).
After local verification and a push, resume the next ready parcel immediately.
CI is checked asynchronously at natural checkpoints and never blocks further goal
work; record pending status honestly and investigate failures as they appear.

Active work remains in `Wip/`: further continuum constructions, Dowker variants
and cardinal foundations. The reviewed CH puncture and product-theory parcels
await promotion. Four generic Luzin modules and a historical countability helper
are retained for their later parcels. The refinement trio is now canonical. The staged
CH generic Luzin set belongs with T26 selection-principle work. Canonical
ordinary Erdős and Novák must be extended for missing results, not recreated.


The [sixth batch](unified-execution/batch-6/research.md) promotes S23's actual
arcless hereditarily decomposable continuum and completes T07, T12 and T27.
It has 273 spaces, 987 theorem records and 15,545 Lean-backed main cells;
the same sixteen researched questions remain. The independent mathematical
and source reviews and canonical preflight pass. The combined clean Lean build, full lint and
all 727 Python/site tests passed. The workers now continue S24/Miller,
C3 Dowker constructions and G1 cardinal/order theory. The 418–1,077 certificate
remains checked at the fifth checkpoint; batch 6 does not claim a refreshed
classification or register the still-unfinished seventh study.

## Reference and historical records

- [Literature requirements and credits](literature-integration/scope.json).
- [Book item audit](grid-completion/book-construction-coverage.md) and
  [Example 32 details](grid-completion/book-32-coverage.md).
- [Study specification](connectedness-separation-study/study.yaml) and
  [research history](connectedness-separation-study/research.md).
- Earlier handoffs: [book](../plans/remaining-book-spaces.md),
  [literature](../plans/literature-integration-remaining.md),
  [study](../plans/connectedness-separation-study.md). Their execution restrictions
  and isolated-worktree counts describe the old sessions; follow the unified plan.
- [Earlier backlog](backlog.md): smaller follow-ups, remaining wider π-Base queue,
  later properties/invariants and owner decisions, preserved for later audits.
- [Project design](../docs/agents/design.md) and
  [historical phase inventory](../docs/agents/state.md).

No new main-property expansion or unrelated study is scheduled. Keep source
layers faithful, open questions honest, and set-theoretic assumptions explicit.
The owner decides contested definitions, the Mathlib pin, contributions policy
and any upstream contact. Nyikos's separate Problem 1 remains deferred.

This note was written by Claude (Anthropic's AI model) and updated by Codex
(OpenAI's AI model), working under the direction of David R. MacIver, who reviews
it and is responsible for it.
