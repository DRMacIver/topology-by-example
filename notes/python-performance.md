# Python test performance

Status: complete, 2026-11-30.

The owner requested faster Python tests after the minimal-Hausdorff follow-up's
629-test suite took 529.51 seconds. That baseline shared CPU with the Lean build
and a site build, so the full-suite comparison is an observed development-workflow
comparison, not an isolated speed ratio. The targeted measurements below compare
the old and new operations directly.

## Causes and changes

- Constructed expressions were evaluated afresh for every caller, including repeated
  subtrees and the same witnesses appearing in several studies. `content.evaluate`
  now caches them with the named rows, under a separate expression key and normalised
  axiom hypotheses. Existing cache invalidation clears both; copied content starts
  fresh. A 300-call nested-expression benchmark fell from 1.214 seconds to 0.00040
  seconds after the initial evaluation.
- Preferred-derivation selection scanned later phases even after choosing every
  derivation. It now stops at completion and skips the duplicate phase when there
  are no deferred clauses. Selection order and verification-status rules are unchanged.
- Frontier construction evaluated full proof trees for candidates that it immediately
  discarded as dominated. It now compiles the same clauses to bitsets, screens
  candidates, and constructs and cross-checks full derivations for retained candidates.
  Mixed statuses, contradictions and unsupported inputs fall back to the original
  evaluator. On 300 real product candidates, evaluation fell from 0.457 to 0.0278
  seconds, with exactly the same states. The real-data invariant test passed in
  35.09 seconds after these and the shared-engine changes.
- The real-site tests built the drafts site twice. A shared module fixture retains
  both consumers' checks while building it once.
- Lean highlighting allocated formatted `Markup` objects for each token. It now
  joins explicitly escaped fragments before wrapping the result. All 20,388 actual
  snippets produced byte-identical HTML; time fell from 5.13 to 2.70 seconds.
- The reader-vocabulary test searched every page separately for each of 6,183 Lean
  identifiers. A trie-factored literal regular expression now matches the same substrings
  in one pass per page. Across all 890 reader pages, compilation and scanning took
  0.426 seconds instead of 13.853 seconds; every page's result matched the old search,
  and deliberate insertion of every known identifier was detected.

Under the same profiling setup, site initialisation fell from 77.30 to 26.47 seconds
and rendering from 50.76 to 38.18 seconds. These include profiler overhead and are
not ordinary build times. No test or integration assertion was removed.

## Correctness checks

The new regressions cover expression-cache reuse and invalidation, separate axiom
hypotheses, filtered content, unknown-space lookups, frontier equality with the
original evaluator, side conditions and unconditional forward clauses, fallback on
mixed statuses and contradictions, parallel consistency checks, and HTML escaping.

An independent reviewer compared 2,800 derivation selections, 3,000 frontier
candidates and 600 HTML outputs with their previous implementations. Two edge cases
found in review (cache-key separation and the parallel contradiction diagnostic)
were fixed and gained regression tests. A separate 5,000-case propagation comparison
covered verification statuses, deferred clauses and contradictory systems exactly.
The identifier matcher also passed 14,000 independent differential comparisons;
unusually long names use a flat literal-pattern fallback to avoid recursion limits.

Use `uv run pytest --durations=20` to expose future regressions. Profiles and
benchmark scripts are kept under `work/performance-*` and are not tracked.

## Final measurements

The complete suite passes **639 tests in 170.65 seconds (2 minutes 50 seconds)**,
with ten new regression cases and no removed tests. An intermediate run before
the batched identifier scan passed 635 tests in 185.28 seconds.

The remaining largest individual costs are the real frontier invariant (33.45 seconds),
the published-site build fixture (31.40 seconds), and the shared drafts-site build
fixture (29.94 seconds). The entire reader-vocabulary check now takes 3.57 seconds,
down from 16.97 seconds in the intermediate run; the rest of that check still
extracts reader text and applies the prose rules.

Content validation and both generated-Lean checks pass without any output change.
The mathematical content is unchanged by this performance pass. The immediately
preceding proof checkpoint passed a clean Lean build and lint; no Lean source was
changed during these optimisations.

## Inventory-growth follow-up

With 203 spaces and 56 main properties, the real frontier invariant test took
244.03 seconds. It requested construction closures under every independent
axiom even though all its assertions concern the unconditional closure and
minimal gaps. Disabling those unused annotations preserves every assertion
and the full property and construction range. The synthetic conditional-witness
test still checks axiom annotations, classification and realization under an
assumed axiom. Independent review confirmed that the optional branch does not
change the values inspected by the real-data test.

The final full suite passed all 654 tests in 184.93 seconds, with this test
taking 19.03 seconds; a separate unconditional analysis took 18.54 seconds. These are workflow measurements rather than an
isolated benchmark. No mathematical content or frontier behaviour was changed.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
