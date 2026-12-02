# Construction-query tool checkpoint

The owner authorized this standalone implementation while the mathematical goal
remained paused. `python -m topology_by_example.construct` now accepts arbitrary
signed partial/full assignments and JSON batches, returning concrete recipes,
labelled SAT refutations, exhausted recorded construction rules or incomplete
searches. It saves full-property/condition states and a resumable operator agenda.
See [the command guide](../../docs/construction-search.md).

The implementation reuses the canonical evaluator, compiled transfer evaluator,
recipe validation and induced implication machinery. A fresh isolated Lean-only
view prevents lower-status premises from leaking into state pruning. All
secondary properties and established conditions participate in equality; both
binary argument orders and repeated arguments are explored. Near misses and
known conflicts are separate; a batch ranks missing facts by potential query
coverage. This is deduction evidence, not a new Lean certificate.

Cache checks include content/implementation/pin fingerprints, property ordering,
assumption/operator context, a corruption checksum and canonical recipe replay.
Changed-input refresh reuses valid recipes but resets exploration. A saved cursor
cannot justify exhaustion: closure replay stays inside normal search budgets.
An interrupted restoration preserves the previous checkpoint and rolls back
partial in-memory reconstruction.

## Verification

- Independent worker reviewed the search-state equivalence, agenda, status
  filtering, context boundaries, cache trust and documentation. Its identified
  interruption bug was fixed and gained regression tests.
- Forty initial synthetic and CLI tests passed. The final focused suite has
  43 passing tests, including three interruption regressions (0.47 seconds).
- One full Python gate passed all 768 tests in 260.40 seconds, including both
  real site modes. The checkpoint-interruption fix was covered by the final
  affected suite rather than restarting that full run. Together these runs
  cover all 771 current tests.
- Real-data smoke: `metrizable,~t2` receives a one-rule refutation;
  `connected,~path-connected` receives the altered long ray as witness.
- A bounded real batch for the three metric candidates retained 5,000 states
  after 21,777 transitions and returned `search_incomplete` for all three.
  The cap is reported honestly; no new classification result is claimed.
- `git diff --check` passes. Canonical Lean, generated assertions and content
  are unchanged, so the prior clean Lean build/lint evidence remains applicable.
  No Lean rebuild or study-certificate recompilation was run for this tooling.

The append-only search is deliberately conservative: exact state equality is
its only pruning, and its first retained representative is not guaranteed to
be a shortest recipe. It searches registered unary/binary operators only.
Finite state space does not imply feasible full saturation; limits and cache
continuation remain essential. General cone/bridge registration and trusted
external-theorem publication are separate remaining work, not hidden premises.
The main goal remains paused.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
