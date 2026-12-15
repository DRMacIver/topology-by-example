# Sampling after pair completion, 15 December 2026

Better pair coverage changes which triples we can see. Among 136,398
distinct minimal triples sampled with the pair audit, **68,527** use
properties retained in the original pilot but had at least one unwitnessed
pair then. Another 29,991 involve a property the pilot dropped. Even at
the sampler's 0.05 gap threshold these groups account for 13,744 and
10,279 of 32,988 triples. These are leads for investigation. Neither
the counts nor the scores establish mathematical results.

For example, consider normal, submetacompact, non-shrinking spaces.
In the pilot no recorded space was normal and non-shrinking. In the
expanded run 79 named profiles have that pair, 405 have normality and
submetacompactness, and 189 have submetacompactness without shrinking.
No named profile with two of the signs has the third undecided. The
triple occurred in one row, and in two rows with the pair filter below.

## Replay the same questions

At `05b0a9b9`, running the [spike](spike/sample.py) with a fresh cache,
empty ledger, seed 1 and 20 rows reproduced the [pilot](spike/pilot-report.md)
counts on 286 properties. The sample included 38 of the 867 unconditional
[forbidden triples](../forbidden-triples/README.md). At `1c7999f04` even
the content sampler with its open-question filters admits none of the 867.

Reclassifying the pilot against the unconditional pair-audit evidence
at `1c7999f04` gives the following partition. Each combination counts once.

| Pilot set | Witness | SAT refutation | Filtered only | Still eligible |
| --- | ---: | ---: | ---: | ---: |
| 5,061 pairs | 4,582 | 332 | 3 | 144 |
| 287,489 triples | 232,460 | 10,700 | 0 | 44,329 |
| First 150 ranked leads | 78 | 41 | 0 | 31 |

The spike included conditional spaces. Of the fresh 136,398 triples,
730 had an old witness, all exclusively on profiles outside the current
unconditional named set. The remaining 37,150 after removing these and
the two groups above were eligible by the old witness test. Only 15,204
actually occurred in the pilot.

## Draw fresh rows

All three runs below use the same pair-completion branch snapshot
`1c7999f04369a01c39c7d96b304882175db52f1e`, 304 properties seen both
ways unconditionally, and 20 CMSGen 6.1.1 draws with seed 1. Counts are
distinct within each run. Changing clauses changes the draws.

| Inputs | Pairs | Minimal triples | Triples scoring ≤ 0.05 |
| --- | ---: | ---: | ---: |
| Content and named profiles | 404 | 197,609 | 45,872 |
| Full unconditional audit | 120 | 136,398 | 32,988 |
| Audit plus pair filter | 0 | 118,756 | 33,804 |

On the *same* 197,609 content triples the audit supplies 99,703 witnesses
and 48 refutations, leaving 97,858. Of the 45,872 high-ranked ones,
17,320 gain witnesses and 46 are refuted. Feeding the sampler the
extra witnesses is particularly valuable even when it already knows
the published exclusions.

To repeat, use the following inputs from that revision.

1. Use `sampling.Setup` with an empty ledger, retaining the 20 content
   open-question filters. Use `pair_coverage.named_profiles` for the
   956 original rows, without partner closure. The content has 3,384 clauses.
2. Follow `pair_coverage.coverage` through the unconditional constructions,
   including catalogue evidence and the CH case split. Close each of the
   11,115 profiles with `theory.consequences`. For sampling, translate
   `sorted(theory.rules)` through `theory.literals` into the sampler's
   variable numbering (3,881 clauses). Score on the same 956 named spaces
   with their improved facts. Use all profiles for witnessing.
3. For the optional filter append the negations of all 361 unwitnessed
   pairs consistent with that theory, in `assignments` order, as search
   restrictions only. Conditional answers count towards the pair project's
   completion target but do not supply unconditional witnesses here.
4. In each run use `random.Random(1).randrange(1 << 30)` successively
   from one generator as in `run_sample`. Deduplicate minimal unwitnessed
   combinations through size three. Apply the rounded gap ratio from
   `Setup.describe` on named spaces.

The pair filter is useful for directing a batch exclusively at triples.
The small difference in high-ranked counts on one seed gives little
reason to prefer it for yield alone. Check conditional examples and the
informal ledger before dispatching leads. Many related triples can
reflect the same underlying question.

---

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
