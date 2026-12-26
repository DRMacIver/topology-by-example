# Conditional study coverage

`tools/study_conditional.py` replays construction recipes in separate axiom
contexts with cited relative consistency. It compares each context with the
unconditional baseline and checks the extra witnesses by recipe replay.

```sh
uv run python tools/study_conditional.py \
  --spec notes/connectedness-separation-study/study.yaml \
  --zfc-run work/study-update/current \
  --recipes-file notes/connectedness-separation-study/conditional-witnesses.txt \
  --output-dir work/study-conditional --verify --progress
```

`--zfc-run` points to a completed, current [study update](study-update.md). Its
existing evidence is validated read-only. Without it, unconditional recipes
still supply a replayed baseline, but the checked ZFC count is zero. Historical
`--inventory` files and `--recipes-file` inputs supply recipes, never proof evidence.
The study's ambient hypotheses apply to the baseline and to every context.
Both can use proved single-space existence statements as ingredients, with
the same catalogue checks as the unconditional search.

By default, contexts come from existing cited axiom-consistency records, recorded
joint contexts and sparse-study conditional recipes. Use `--assume diamond` to
select one context. Repeated flags select separate contexts; for example,
`--assume ch --assume '~ch'` does not combine CH with its negation. A comma-separated
argument selects a joint context and must have recorded joint consistency.
Equivalent contexts use the checked implication closure, not textual equality.
The output retains the consistency citation and exact Lean hypotheses.

There is no new search expansion by default. `--search-steps`,
`--max-evaluations`, `--max-states` and `--seconds` explicitly bound construction
search. Reuse the same output directory to retain partial recipes and search
progress. A budget stop is not exhaustion. Each context has its own checkpoint;
contradictory contexts never share a deduction state.

Explicit expansion spends at most half of each step's evaluation and time budget
on a finite priority queue combining newly available conditional spaces with
canonical ingredients. Sums come first, with both operand orders retained. The
fair search receives the remaining budget; a one-evaluation step goes entirely
to fair search. Priority attempts, including dominated results, count towards
the shared limit. The exact queue and context bind its resumable cursor. This
schedule can find useful witnesses sooner, but does not certify exhaustion.

Replay can reuse unconditional recipe computations when their complete asserted
facts, proof provenance, side conditions and transitive named dependencies agree.
A newly enabled guarded rule disables that optimization for its context. Cached
rows are copied. Verification checks the recipe in its own context. The
recorded priming count measures inserted cache entries.

## Evidence and counts

The top-level `run.json` records the canonical candidate cover, replayed and
checked ZFC patterns, each context, and distinct-row unions. Context directories
contain recipe provenance, inventories, search checkpoints and verification
evidence. Reuse checks inputs and artifact hashes and replays checked recipes.
Stale entries remain visible but contribute zero checked patterns. Pending
contexts survive an interruption before their own update starts.

The runner uses recorded Lean-status facts. It does not generate or compile
Lean, or publish a study. Check original claims against the compiled library
using the [verification workflow](verification.md).

- A replayed witness is a candidate for verification.
- A checked conditional witness has passed replay under the displayed hypotheses.
- A checked ZFC witness remains a separate, stronger result.
- A conditional resolution in one direction does not prove independence.
- SAT refutations are reported as **unverified** and contribute no checked patterns.

Count a pattern only once in overall coverage, while preserving every available
context and proof. Under the study's prioritisation policy, a checked conditional
resolution removes the pattern from the main completion queue. Expensive removal
of its assumptions becomes a refinement question with honest research provenance.
Pass the completed output to the [opportunity reporter](study-opportunities.md)
with `--conditional-run` to apply this priority mechanically. That reader checks
the current ZFC baseline and conditional recipe evidence before assigning credit.

## Failure and recovery

Outputs are locked and manifests are checksummed. Do not edit generated artifacts
or run concurrent writers in one output directory. A failed or interrupted check
does not retain a successful current count. Repeat the same command to resume.
Changed canonical inputs or proof records require replay.

Use a separate output directory for a different study or property order. Keep it
outside the unconditional run, source inputs, canonical content and Lean tree.

Tests: `tests/test_study_conditional.py`.
