# Haiku literature scan of the open-problems catalogue

## What was run

On 2026-12-08 Claude Haiku scanned the 4527 problems of `notes/open-problems-survey/catalogue.json` that were not in the earlier 300-problem sample. For each problem it was allowed at most three web searches and asked to find a published resolution of the question as formalised in Lean, and to flag any suspected defect in the Lean statement. For every claimed find or suspected defect, one formalisation attempt was then made: the same model tried to prove the Lean statement or its negation, or to say why it could not. One problem (`TBE-OP-2882`) had a web search that did not work and is listed as not properly scanned.

## Headline counts

Scanned: 4527. Ledger records: 639 (335 claimed finds, 325 defect flags, 22 with both, from the full scan; plus 1 verified proof from the earlier sample, `TBE-OP-4857`). Not found: 2074. Partial only (no defect flag): 1814. Not properly scanned: 1.

Since the scan, verified resolutions have been recorded in the repository (`data/open-problems/solutions/`), mostly by other work, for 129 of the 639 ledger records (field `solved_in_repo: true`), for 79 of the 2074 problems listed as not found, and for 87 of the 1814 listed as partial only (`not-found.json` lists all 166 such ids under `solved_in_repo`). Counts updated 2026-12-09.

| class | count |
|---|---|
| `found_and_formalised` | 19 |
| `found_failed_to_formalise` | 422 |
| `found_disputed_by_formaliser` | 198 |
| `found_not_attempted` | 0 |
| total | 639 |

Obstacle kinds within `found_failed_to_formalise`:

| obstacle_kind | count |
|---|---|
| `deep_theorem` | 356 |
| `independent_of_zfc` | 40 |
| `missing_library_theory` | 12 |
| `finding_wrong` | 6 |
| `other` | 4 |
| `statement_shape_mismatch` | 3 |
| `source_unreadable` | 1 |

By tier (records per class; last column is all scanned problems of that tier):

| tier | found_and_formalised | found_failed_to_formalise | found_disputed_by_formaliser | found_not_attempted | scanned |
|---|---|---|---|---|---|
| A | 4 | 105 | 34 | 0 | 782 |
| B | 14 | 302 | 153 | 0 | 3473 |
| C | 1 | 13 | 10 | 0 | 253 |
| S | 0 | 2 | 1 | 0 | 19 |

## Caveats

1. Every claim here is an unaudited claim by a small model. In the audited 300-problem sample about 84% of such claims survived an independent audit (31 of 37), and the model's own second-opinion pass wrongly rejected valid claims, so `found_disputed_by_formaliser` is not a refutation.
2. "Not found" means only that three searches did not find a resolution. False negatives were not measured.
3. Nothing here changes a problem's status. A problem is solved only with a Lean proof recorded in `data/open-problems/solutions/`.
4. A machine-checked proof of the Lean statement is not by itself a resolution of the mathematical problem, since the statement may be misformalised. The 19 formalised records carry an `audit` field from an independent Opus audit (see below); most of these proofs exploit a defect in the Lean statement.

## How to read the ledger

`ledger.json` is a list of records sorted by id, one per problem with scan verdict `found_resolution` or a suspected statement defect. Fields: `id`, `title`, `lean_name`, `tier` (from the catalogue); `scan_verdict`, `claimed_answer`, `claimed_lean_truth`, `confidence`, `summary`, `sources`, `defect_suspected`, `defect_reason` (the scanner's claims); `class` (one of the four above); `formalisation` (`outcome`, `direction`, `obstacle_kind`, `obstacle`, `missing_ingredients`, `proof_outline`, as reported by the formalising agent); `solved_in_repo` (whether a verified resolution of the problem is now recorded in `data/open-problems/solutions/`); and `audit` (formalised records only: `classification`, `direction`, `exploits`, `proposed_fix`, `siblings_with_same_defect`, `literature_source`, `confidence`, `notes`, and `citation_verified_by_auditor`). The record for `TBE-OP-4857` comes from the earlier sample and has `origin: earlier_300_sample` and `sample_audit_verdict`. Free text is truncated to about 1500 characters. `class` is decided mechanically: the 19 mechanically verified proofs are `found_and_formalised` whatever the agent reported; otherwise formalisation outcome `finding_looks_wrong` gives `found_disputed_by_formaliser`, and any other failure gives `found_failed_to_formalise`. `not-found.json` lists ids for `not_found`, `partial_only` (no defect flag) and `not_properly_scanned`. The scratch Lean files are not tracked.

## Earlier 300-problem sample (separate)

The first 300 problems were evaluated earlier, with an independent Opus audit of 37 claimed resolutions. Details are in `sample-300.json`; this is not merged into the ledger.

| Haiku verdict | count |
|---|---|
| still_open | 203 |
| partial_progress | 60 |
| literature_resolved | 32 |
| statement_defective | 4 |
| solved_directly | 1 |

| Opus audit verdict | count |
|---|---|
| not audited | 263 |
| confirmed | 19 |
| confirmed_with_caveat | 12 |
| refuted | 5 |
| undetermined | 1 |

Formalisation was also attempted for 30 problems of this sample (those listed with a `formalisation` field in `sample-300.json`); 1 of the 19 verified proofs below belong to it (TBE-OP-4857); it is included in the ledger as an extra record.

## The 19 formalised problems

Verified: type-checks, no `sorry`, standard axioms only, direction confirmed. "P" means the Lean statement itself is proved; "not P" means its negation is proved.

An independent Opus audit (2026-12-08) classified the 19 proofs: 15 exploit a defect in the Lean statement (`statement_defect`), so they say nothing about the mathematical problem; 3 prove or refute a faithfully stated question from the literature (TBE-OP-0466, TBE-OP-3427, TBE-OP-3877); and 1 (`TBE-OP-4857`) refutes a faithfully formalised conjecture mined by this project, not a question from the literature. A later literature check (2026-12-09) found that all 3 questions classed `genuine_resolution` had already been answered in the literature: `TBE-OP-0466` by Juhász, van Mill and Soukup (arXiv:2511.13850, Section 4.3), `TBE-OP-3427` by Filipów, Kowitz and Kwela (arXiv:2308.12594, Theorem 2.4(1)), and `TBE-OP-3877` by Osipov and Reznichenko (arXiv:2610.08206, Remark 6.9). These proofs formalise known answers, and their `audit` records carry a `literature_answer` field. The `audit` field of each record gives what the proof exploits and a proposed fix. Where the audit cites literature it read only at abstract or summary level (TBE-OP-1670, TBE-OP-3600, TBE-OP-3693, TBE-OP-3877), the citation is unverified by the auditor (`citation_verified_by_auditor: false`); the `TBE-OP-3877` citation was read in full text by the later check.

| id | direction | audit classification | note |
|---|---|---|---|
| `TBE-OP-0250` | not P | statement_defect |  |
| `TBE-OP-0279` | not P | statement_defect |  |
| `TBE-OP-0466` | not P | genuine_resolution | formalises an answer already in the literature |
| `TBE-OP-0768` | P | statement_defect |  |
| `TBE-OP-1048` | P | statement_defect |  |
| `TBE-OP-1670` | not P | statement_defect |  |
| `TBE-OP-1761` | P | statement_defect |  |
| `TBE-OP-2844` | not P | statement_defect | agent self-report differs: outcome finding_looks_wrong, direction proves_negation |
| `TBE-OP-3009` | P | statement_defect |  |
| `TBE-OP-3032` | P | statement_defect |  |
| `TBE-OP-3054` | P | statement_defect |  |
| `TBE-OP-3391` | not P | statement_defect |  |
| `TBE-OP-3427` | P | genuine_resolution | formalises an answer already in the literature |
| `TBE-OP-3600` | P | statement_defect | agent self-report differs: outcome finding_looks_wrong, direction proves_prop |
| `TBE-OP-3693` | not P | statement_defect | agent self-report differs: outcome finding_looks_wrong, direction proves_negation |
| `TBE-OP-3877` | not P | genuine_resolution | formalises an answer already in the literature |
| `TBE-OP-4130` | P | statement_defect |  |
| `TBE-OP-4340` | P | statement_defect | agent self-report differs: outcome finding_looks_wrong, direction proves_prop |
| `TBE-OP-4857` | not P | faithful_but_trivial_problem | earlier sample (extra ledger record) |

Follow-up in the repository (2026-12-08). The four proofs of faithfully stated problems were cleaned up for `lean/TopologyByExample/OpenProblems/Solutions/`. Two of them (`TBE-OP-3427`, `TBE-OP-3877`) formalise answers already in the literature (cited above) and are recorded as solutions with resolution `literature_resolution`. The other two, `TBE-OP-0466` (whose answer is also in the literature) and `TBE-OP-4857` (a conjecture mined by this project, not a question from the literature), had meanwhile been formalised independently and recorded on the main branch first, so the proofs from this scan were dropped in favour of those records. Where the fix was clear, the defective Lean statements were corrected (`TBE-OP-0250`, `1048`, `1670`, `2844`, `3009`, `3032`, `3391`, `3600`, `3693`, `4130`, and `TBE-OP-3757` from the earlier sample); the old proofs no longer apply to them. The others (`TBE-OP-0279`, `0768`, `1761`, `3054`, `4340`, and `TBE-OP-4110` from the earlier sample, plus their siblings `TBE-OP-1741`, `4341`, and `4643`) were corrected against their original sources on 2026-12-09 and their catalogue notes updated accordingly.

## For a follow-on agent

The 19 formalised records have been audited (above). Records of class `found_failed_to_formalise` carry the source, the obstacle, the missing ingredients and a proof outline, so each is a lead for a formalisation attempt. Suggested order: take obstacle kinds other than `deep_theorem` and `independent_of_zfc` first (`statement_shape_mismatch`, `missing_library_theory`, `other`), since they are the likeliest to be cheap; then `deep_theorem` records whose summary gives a short published proof and high confidence; leave `independent_of_zfc` for last, since it needs a forcing argument. Treat `found_disputed_by_formaliser` as a lower-priority review queue rather than a rejection, and re-read the source before accepting either side. A suspected statement defect is a prompt to re-check the Lean statement against the problem as stated in the literature. Any resolution actually established must be recorded in `data/open-problems/solutions/` (one YAML file per problem) with the usual credit rules.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.

## Opus audit of the claimed literature finds (2026-12-09)

`opus-audit.json` records a second pass over the 252 claimed literature resolutions in the
ledger that were still unaudited and not yet solved in the repository. One Claude Opus agent
per claim fetched the cited source and judged whether it settles the question as catalogued.
Each record gives the verdict, the citation, how much of the source was read (`source_read`:
full text, abstract only, or secondary sources only), the evidence in the agent's words, a
proof sketch where it has one, and a rating of how hard a formalisation would be.

| Verdict | Count |
|---|---|
| resolved in the literature | 203 |
| independence or consistency result | 19 |
| resolved directly by an argument | 2 |
| statement defect | 6 |
| partial result only | 2 |
| claim not supported by the source | 19 |
| source unreachable | 1 |

Of the 252 verdicts, 184 rest on the full text of the source, 23 on an abstract and 45 on
secondary sources; the last two groups are not confirmed. These are still agents' reports:
no catalogue status is changed by them, and a problem counts as solved only with a Lean proof
in `data/open-problems/solutions/`.

For the 29 results rated easy or moderate to formalise (three statement defects aside), an
Opus agent attempted a Lean proof. 27 compile with no `sorry` and only the standard axioms.
An independent Opus review of each (`lean_attempt.review`) classed 24 as settling the question
as posed (23 formalising a published answer, and TBE-OP-0634 by a direct argument for which
the reviewer found no published answer) and 3 as exploiting a defective definition
(TBE-OP-1811 `IsContinuousLDomain`, TBE-OP-3290 `IsAlphaThreeHalvesSpace`, TBE-OP-4128
`HasContinuousSeparatingFamily`). TBE-OP-1185 and TBE-OP-4204 were not completed. On 2026-12-09, PR #155 integrated the 24 Opus-verified proofs (plus 1 additional verified proof) and corrected the three defective definitions (`IsContinuousLDomain`, `IsAlphaThreeHalvesSpace`, `HasContinuousSeparatingFamily`) and the other confirmed statement defects from the audit; PR #168 then synced 201 literature-check `status_notes` into `catalogue.json` and formalized 11 further literature resolutions (including the corrected `TBE-OP-1811`, `3290`, and `4128`).

The audit, the briefs and the proofs were produced by Claude (Anthropic's AI model) working
under the direction of David R. MacIver.

## Audit of Tier S and Tier A `defect_suspected` flags (2026-12-09)

All 46 remaining unaudited Tier S and Tier A records in `ledger.json` with `defect_suspected: true` (out of 49 total; `TBE-OP-0250` was fixed earlier and `TBE-OP-0279`, `TBE-OP-0768` were fixed alongside the other PR #148 defects) were audited against their Lean definitions and source statements:

- **5 genuine Lean defects fixed:** `TBE-OP-0129` (added downward-surjectivity of the height function `ht` in `GCHWithEveryOmegaTwoAronszajnTreeSpecial`), `TBE-OP-0566` and `TBE-OP-0567` (added connectedness `∀ x y, {(x, y)} ∈ ℰ` to `IsCoarseStructureOn`, also fixing sibling `TBE-OP-2106`), `TBE-OP-0767` (lowered the 0-based predecessor count below `α` from three to two in `BorelOrderSpectrumOmitsIntermediateCountableOrdinal`), and `TBE-OP-0870` (generalized `IsRingTopology` and `EveryInfiniteAssociativeRingNondiscreteT2` from `[Ring R]` to `[NonUnitalRing R]`).
- **24 Type C consistency-convention flags:** Lean statements encoding consistency/independence questions as plain ZFC propositions per the repository's Type C convention (no defect in the mathematical translation).
- **17 false alarms:** Lean statements faithfully matching their source problems (with minor docstring/prose polishes applied to `TBE-OP-0202`, `TwoWinsBMKTactic`, and `TBE-OP-0592`).

## Audit of Tier B and Tier C `defect_suspected` flags (2026-12-09)

All 252 remaining unaudited and unsolved Tier B and Tier C records in `ledger.json` with `defect_suspected: true` (out of 270 total; 9 were already Opus-audited in PR #148, 8 already have verified genuine solutions in `data/open-problems/solutions/`, and 1 was already corrected earlier) were audited across 16 module-grouped batches against their Lean definitions and original sources:

- **32 genuine Lean defects fixed** (+ 12 affected siblings across 16 Lean modules): `TBE-OP-1297` (`StarCompactSpace`), `2144` & `2148` (`BetaNatAndUltrafilters`), `2183` (+ `4292`, `CompactaAndHomogeneity`), `1585` (`ContinuaAndDimension`), `2598`, `3000`, & `3315` (`EncyclopediaAndHandbook`), `2573` & `4506` (+ `4617`, `Opit1SetTheoretic`), `2604` (+ `1752`, `3017`, `3018`) & `3063` (`Opit2Ch01To17`), `2126` (+ `0183`, `1705`, `3694`, `Opit2Ch18To37`), `3716`, `3736`, & `4472` (`PearlTopologyProceedings1`), `1431` (`PearlTopologyProceedings2`), `1321`, `1322`, `1323`, `1324`, `2526` (+ `1240`), & `3414` (`PorterWoodsMonkSetTheory`), `2249` (+ `2704`, `QagtPartQ2`), `2853` & `3288` (`RecentProgress2`), `1675` (`RecentProgress3Part2`), and `1729`, `2602`, `3309` (+ `3984`), `3426`, & `4376` (+ `4372`, `SpmAndArxivSurveys`).
- **3 minor docstring/prose polishes:** `TBE-OP-2265`, `2413`, and `3789`.
- **80 Type C consistency-convention flags:** Lean statements encoding consistency/independence questions as plain ZFC propositions per the repository's Type C convention.
- **137 false alarms:** Lean statements faithfully matching their source problems (plus all 8 already-solved flagged records confirmed as Haiku false alarms).

The 2026-12-09 PR #148 source fixes, Tier S/A/B/C defect audits, and metadata refreshes were performed by Antigravity (Google DeepMind's AI agent) working under the direction of David R. MacIver, who reviews it and is responsible for it.
