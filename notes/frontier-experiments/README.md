# Mining a varied set of topology questions

**Draft research record, 24 December 2026.** We want 10,000 questions with little shared solution work, fewer than 10% near-trivial and more than 10% exceptionally difficult. A useful starting point is the [candidate list](replay/caps/candidates.csv) at 95% coverage and a cap of ten. Both difficulty targets remain open. The list records unanswered queries under a bounded search, with no claim of novelty or literature status. Nothing here is a verified addition to the theory.

## What to read

1. [Pilot](pilot/findings.md) and [initial audit](pilot/audit.csv). A minimal gap is a satisfiable signed assignment with a recorded witness for every single deletion but no known witness for the whole assignment. A Boolean model alone does not realize a space. Search the existing query language and construction operators before spending mathematical effort. Stay with the existing vocabulary for now, since adding properties can create many gaps due just to missing coverage.
2. [Mining and historical replay](replay/README.md). The frozen baseline is 8b73cf96a3d7bc98b045c09744891cd2e395ec48. On 313 properties we retained 207,847 triples after the first screening. The [coverage sweep](replay/coverage.csv) tests whether any sufficiently complete profile is jointly SAT-compatible with a query. Sparse profiles otherwise make almost everything look compatible. The earlier [solver trial](replay/trial.csv) and its [key](replay/trial-key.csv) were designed before the latest selector. They are a separate experiment.
3. [Shadow theory](shadow/README.md). Keep unverified rules and constructed profiles isolated, run the query engine against the augmented theory, and record every question answered as a side effect. Compare against the [first ten](replay/vibe80.csv) and [individual impact](shadow/impact.csv). Eight proposed answers removed 5,987 reserve triples, including 2,008 of the original 9,929 at 80%. Six easy answers alone removed 1,669 reserve triples.
4. [Rounds 2–4](shadow/rounds/README.md) and [rounds 5–14](shadow/rounds/ten.md). A newly witnessed triple can expose quadruples. Require witnesses for all four faces and screen the resulting sample. Refutations instead exclude all extensions. Counts below include the effects of re-closing profiles. The arithmetic of a frozen pool and the size of the next frontier answer different questions.
5. [Diversity replay](replay/diversity/README.md) and [summary by size](replay/diversity/means.csv). How many questions can one later space answer? Do two witnessed questions share any witness? How many profiles carry most of the work? The answers depend on the denominator. Compare fixed portfolio sizes and the first 500 witnessed questions separately.
6. [Coverage and caps](replay/caps/README.md), [77 comparisons](replay/caps/comparison.csv) and [blind review](replay/caps/audit.csv). The late experiments use triples only. The final CSV excludes shadow answers and replaces the three additional quick answers found in its seed during the audit.

## How quickly did easy answers run out?

| Round | Sample answered | Other answers in the old frontier | Next frontier |
|---|---:|---:|---:|
| 2 | 7/10 | 16,093 | 17,877 |
| 3 | 8/10 | 5,186 | 11,807 |
| 4 | 7/10 | 1,272 | 11,074 |
| 5–14 combined | 44/100 | 6,671 | 15,112 |

The first three follow-ups had diminishing collateral returns. Later returns were irregular. During the last ten rounds, 6,715 questions were answered, another 3,163 became compatible with a sufficiently complete profile, and 13,916 entered the filtered pool. The [transition table](shadow/rounds/changes.csv) separates these effects. The frontier stops at four literals. Population counts precede individual query checks.

Of the [100 later draws](shadow/rounds/effort.csv), 24 were near-trivial given the notebook so far, 20 needed a separate idea, and 56 got no quick answer. Sixteen of the 24 immediate answers reused a [construction family](shadow/rounds/families.csv). All eight positive arc-connectedness draws got answers, six using one family. Near-trivial judgements covered 4 of 36 triples and 20 of 64 quadruples. The [signed property table](shadow/rounds/signals.csv) is exploratory. Repeated use of a construction confounds the apparent difficulty of individual properties. The first three follow-ups did not use the later grading rubric.

## What survives a larger sample?

Under the 80% historical filter a random set of 10,000 had a mean peak of 398 questions answered by one profile. Relaxed pair caps brought this to 190. Penalising overlap between narrow near-witness sets brought it to 104. Those sets prefer profiles that match two signs and leave the third unknown. Even among exactly 500 witnessed questions, the respective peaks were 169, 109 and 62. A [four-profile family](replay/diversity/7family.csv) together covered about 414 random questions versus 93 with the narrow penalty. Logical similarity here uses unit propagation. Neither profile identity nor clause order recovers proof dependencies.

The later sweep used the full historical pool with fresh seeds. Increasing the threshold admits more questions. A cap binds separately in four overlapping approximate clusters, so a cap of ten still allows one space to answer many more than ten questions.

| Minimum coverage for veto | Cap | Minimum post-shadow fill up to 10k | Historical peak | Shared pairs among witnessed | Effective first witnesses |
|---|---:|---:|---:|---:|---:|
| 85% | 25 | 10,000 | 91 | 5.17% | 35 |
| 90% | 10 | 10,000 | 56 | 2.71% | 67 |
| 95% | none | 10,000 | 52 | 1.69% | 116 |
| 95% | 10 | 10,000 | 52 | 1.71% | 118 |
| 95% | 5 | 10,000 | 61 | 1.76% | 126 |
| Off | 10 | 10,000 | 66 | 1.36% | 246 |

The fill test uses the December 23 reserve after 8,433 informal shadow answers. Diversity measures use the December 18 frontier and December 23 witnesses. The latter replay predates individual query screening. The soft penalty did most of the work. The cap is a guard against local repetition. Dropping the coverage filter merits a further trial because it improved overall concentration while worsening the single largest cluster.

## Follow-up trials

- [Operator graph and historical replay](replay/dag/README.md) measures the size of a mutually incomparable selection under bounded transfers.
- [Blind coverage comparison](replay/dag/blind/README.md) grades 198 distinct questions from three overlapping portfolios of 10,000. The audit found 8, 9 and 8 immediate answers per 100.
- [Unrestricted shadow updates](replay/free/README.md) drops diversity controls except equivalence deduplication. Six rounds removed 731 representatives out of 126,427. The final fresh 100 contained two immediate answers. Selection and assessment differ between trials, so the difference cannot be attributed to diversity controls alone.

The follow-up archive includes the three audited portfolios and [per-round removals](replay/free/removals.csv). The full unrestricted reserve, graph certificates and native inputs remain local. Set P to the query-enabled Python executable for the free trial.

## Remaining work

- Measure both tails of difficulty on an independent probability sample with equal effort, independent contexts and a second mathematical review. The fresh audit found six immediate and four accessible answers among 100 questions across five settings. Twenty draws per arm cannot certify either target. Record failed attempts separately from evidence of genuine difficulty.
- Retest after grouping constructions by mathematical mechanism, including distinct spaces with the same underlying trick. Hold entire families out of tuning. A theorem or construction discovered during testing should be replayed across the full portfolio before drawing another batch.
- Compare the 95% setting against no veto with the same cap and a fixed candidate budget. The shadow theory was tuned on 80%, which biases comparisons of how many easy answers it catches. Similarly, rapid historical resolution partly reflects deliberate targeting of promising questions. The [attention controls](replay/attention.csv) cannot remove that bias.
- Recheck the [informal arguments](shadow/rounds/ten.md), especially the non-Hausdorff gluings, and review the rejected examples before formalising any of them. Extend query screening and literature checks before using a candidate as a public problem. Test mixed arities separately.

## Checking and resuming

Run `python3 notes/frontier-experiments/check.py` from the repository root. It uses the standard library to regenerate both comparison tables in temporary directories, check the sample and frontier accounting, parse the scripts and JSON, and check the recorded coverage, uniqueness and bucket constraints on the 10,000 rows. It does not reconstruct the SAT or mathematical evidence.

This directory preserves the notebook sources and selected result tables. The scripts are work in progress, with relative paths, file-based handoffs, platform-specific compilation and dependencies on prior stages. Do not run the original pipeline in the tracked tree. In a fresh checkout at the frozen revision, stage the pilot, replay and shadow directories in an empty ignored work directory, following the individual notes. The archive excludes environments, native binaries, extracted Git trees, raw shards, superseded full portfolios and multi-gigabyte profile caches. References to those files in the stage notes describe the original computation. A clean end-to-end rebuild still needs a cache bootstrap and dependency manifest. The two local dashboards can be regenerated from the scripts with the corresponding inputs. The CSV summaries are readable without those dependencies.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
