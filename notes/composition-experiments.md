# How much topology can the library already compose?

On 11 December 2026, the largest measured gain came from **reusing general
theorems proved inside individual problem solutions**. Nine implications
missing from the property solver yield exclusions for 112 study candidates.
Seven short proofs cover them all. The other particularly useful result was a
single sufficient hypothesis for six catalogue questions.

This is a retrospective experiment on commit `8a55e221`. Nothing here changes
the published classifications or solution records. The counts refer to the
files at that revision, including solutions beyond the roadmap's last census.

## 1. An embedding as a source of obstructions

We cut [the dyadic module](../lean/TopologyByExample/Theorems/CompactHausdorffDyadicTheorems.lean)
before its final four theorems and re-elaborated the prefix. This matters because
all four inheritance lemmas are private. We matched their conclusion predicates
to failures on the Cantor cube of weight ℵ₁. Each match gives a contradiction
for a nonmetrizable dyadic compactum by pulling the property back along the
embedding of the cube.

Lean checked all four reconstructions. Countable tightness, complete normality
and radiality each give metrizability. For scatteredness we supplied the extra
step from first countability of a scattered compact Hausdorff space to
countability. The embedding theorem, proof pattern and final scatteredness
step were supplied by hand. The pairs of lemmas were found mechanically.

As a separate control, deleting the four corresponding dyadic implication
records together before constructing `Theory` left **zero of four** consequences
entailed by the remaining Boolean theory. With the records restored, none of
the 419 compact Hausdorff patterns in the experiment was further excluded.
The useful abstraction here is a theorem about a compulsory subspace. Exporting
inheritance lemmas would avoid recompiling a source prefix to reuse them.

## 2. From cardinal bounds to topological predicates

We mapped seven cardinal functions to their countability predicates and
traversed unconditional inequalities in
[the cardinal library](../lean/TopologyByExample/Cardinals/Inequalities.lean).
Lean checked ten consequences from order paths and five from explicitly
adapted continuum bounds. The order paths were all redundant in the property
solver. Three of the continuum bounds added information.

| Hypotheses | Conclusion |
| --- | --- |
| Countable | Weight at most the continuum |
| Hausdorff, first countable, ccc | Cardinality at most the continuum |
| Hausdorff, first countable, Lindelöf | Cardinality at most the continuum |

For example, the [last bound](../content/theorems/first-countable-lindelof-cardinality.md)
is already a theorem page of kind `general`. The solver cannot consume it in
that form. Lean also checked the ccc bound on the
[bounded part of Bell's ladder space](../content/spaces/bell-ladder-bounded-space/index.md).
The experiment handles specific nonlinear inequalities and does not implement
general cardinal arithmetic.

## 3. Reusing solutions

The existing signature harvester returned 39 candidate implications in
`OpenProblems.Solutions`. The property theory already entailed 30. All nine
remaining statements passed independent Lean application checks with exactly
the proposed hypotheses, conclusion and a general universe. We added them
and the three cardinal implications to an in-memory SAT solver.

| Study | Patterns tested | Excluded | Main reason |
| --- | ---: | ---: | --- |
| Non-Hausdorff and domain theory | 645 | 68 | 52 by second countability of countable core-compact Scott spaces, 4 by countability, 12 by the KC property |
| Homeomorphism groups | 5,023 | 40 | 34 by countable dense homogeneity, 6 by discreteness |
| Other properties | 2,155 | 4 | Second countability from local connectedness and zero-dimensionality with either separability or Lindelöfness |
| Polish spaces | 3,227 | 0 | |
| Compact Hausdorff | 419 | 0 | |
| Compact connected CW complexes | 1,212 | 0 | |
| Separation, connectedness and covering | 19 | 0 | |

Each test used the full bit pattern and ambient assumptions from a sparse
manifest, excluding the patterns in its witness list. These are gaps in that
particular list. Some have separate treatments or conditional resolutions.
For every exclusion, Python checked containment of the forbidden literals
and Lean checked the corresponding general implication. This does not
rebuild the study certificates. The ordering of rules can affect attribution.

The 12 additions gave **184** extra signed deductions on **93** of 552 named
spaces and **119** on **44** of 474 proved existential profiles. These are SAT
deltas against full baseline implication closure. We did not reconstruct all
303 individual proofs. An existential profile records only what is guaranteed
of one common witness.

We also matched witnesses against complete study profiles. Exactly one matched,
both before and after the additions. The six facts supplied by
[TBE-OP-5490](../lean/TopologyByExample/OpenProblems/Solutions/TbeOp5490.lean)
about the sum of the integers and the real line suffice for all 31 Polish
coordinates, pattern `0010000000001000110100100111111`. We generated a proof
using forward application and contraposition and checked the resulting
existential statement in Lean. The proof uses only the earlier solution's
statement. No inspection of its construction was necessary.

## 4. Shared obligations

The search also included 67 generated existence questions without a solution
record. No unconditional witness or exclusion was found for these. The search
omitted 102 spaces with construction assumptions, including inherited requirements.
Allowing those spaces would have produced apparent matches for 15 catalogue
questions, without establishing unconditional answers.

We grouped one-literal gaps by source and signed property, requiring every
other literal on the same witness. The SQLite snapshot contains 226 obligations
for 47 study patterns and 47 catalogue questions. Of these obligations, 52
serve multiple targets and 13 cross the study/catalogue boundary. A missing
literal can be false. A proposed strengthening of an existential profile asks
for some witness satisfying the stronger statement.

The two highest-ranked leads came from 5322 and 5355 with perfect normality
added. Both records use the same construction. Removing unnecessary
hypotheses by unit propagation gave the following **sufficient condition**.

> A compact, separable, perfectly normal, locally connected T₀ space that
> fails local path connectedness would answer 5010, 5012, 5181, 5226, 5230
> and 5310 affirmatively.

Lean checked the implication to the conjunction of the six actual catalogue
propositions. Compactness gives weak local compactness. Metrizability would
then give complete metrizability and hence local path connectedness.
Second countability would imply metrizability under the separation hypotheses.
We have no such witness. The reduction gives no converse.

## 5. Incremental discovery

We saved a satisfying Boolean assignment for each of 12,767 queries, then
inserted the 12 additional rules one at a time. A still-valid assignment
certifies continued consistency. Only queries whose assignment violated the
incoming clause went back to SAT. Once excluded, a query stays excluded under
further insertions.

The replay made **1,245** additional SAT calls, compared with 153,204 for
rechecking every query after every insertion. A separate cold solve of all
12,767 queries after the final insertion agreed on the exact surviving set.
These are solver calls, not wall-clock speedups. The prototype still scans
the cached assignments, recomputes witness closure separately and rebuilds
the obligation snapshot. Rule deletion and changed definitions need a rebuild.

## Reproduction and next step

With the pinned Lean library built, run
`uv run tools/composition_experiments.py` from the repository root.
The script targets this snapshot, including the dyadic source boundary
and Polish control. Use `--lean` with an already configured `LEAN_PATH`.
The local run used prebuilt modules from a sibling worktree on the same
Lean revision. The script fails on Lean warnings or unexpected axioms.

Under `work/composition/`, inspect `results.json` for each target, gain,
exclusion and obligation, `rules.json` for proof templates, `harvest.json`
for extraction provenance, and `obligations.sqlite` for the relational query.
The four Lean replays are `Embedding`, `Cardinal`, `Solutions` and `Consequences`.
The last includes `witness`, `shared` and the seven exclusion proofs.
All 40 reported declarations used only propext, classical choice and quotient
soundness.

To inspect obligations spanning a study and the catalogue, run the following
query on the snapshot. A sign of 1 requests the property and 0 its negation.

```sql
SELECT source, property, sign, count(*) AS targets, group_concat(goal)
FROM gap
GROUP BY source, property, sign
HAVING min(goal LIKE 'TBE-OP-%') = 0 AND max(goal LIKE 'TBE-OP-%') = 1
ORDER BY targets DESC, source, property, sign;
```

The input Git tree IDs were `f3caf296` for Lean, `9b802378` for content
and `365abd50` for the solution records. The catalogue blob was `b1609b34`.
The [base revision's Checks run](https://github.com/DRMacIver/topology-by-example/actions/runs/48897156875)
covers the unchanged Lean build and lint.

The highest-return next step is to give the nine solution rules and three
cardinal bounds canonical implication interfaces and regenerate the affected
studies. A separate witness interface for existential theorems would let
study generation use 5490 directly. The measured gain from the cardinal
experiment came entirely from the continuum adapters, so further work there
should prioritize bounds that cross the boundary between cardinal and
topological statements.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
