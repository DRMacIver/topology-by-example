# Study automation batch 6: reuse unchanged proofs

The preceding mathematical batch completed the three literature candidates and
reached 479 checked patterns: 454 in ZFC, 15 additional diamond, three additional
normal binary Souslin-tree and seven additional club-guessing-star patterns.
There remain 598 candidates without a checked resolution. This automation batch
adds no mathematical resolutions.

## Problem and implementation

The Good integration changed none of the three unconditional proof bodies but
forced a 737.5-second recheck. The exporter now records import contexts explicitly
and retains them for unchanged bodies. Each body change selects the conservative
current catalogue again. The proof identity binds the exact three sources,
ordered mathematical tables and resolved dependency bytes. Catalogue provenance
remains a separate current attestation.

The pinned Lean parser discovers the current transitive imports, including
module-system flags and implicit imports. Byte fingerprints cover source,
compiled companions, toolchain, build configuration, native libraries and actual
search-path resolution. The verifier runs Lake's no-build readiness check, takes
one fresh union snapshot for the proof and current contexts, and repeats it after
checking. Projecting that freshly discovered graph avoids duplicate byte reads.
Neither a saved import plan nor a dependency digest grants proof authority.

A separate current-context assertion module checks the property definitions,
hidden conditions, signed witness conjunctions, carrier topology inference,
existence, row tables and classification interface using definitional equality
and the retained theorems. This prevents a new notation or instance from silently
changing the meaning of unchanged source text. Readers share the verifier's
current evidence validation. Failed or interrupted checks clear current success.
Conditional witness caches retain their existing conservative policy.

## Review and checks

The work was split into import rendering, dependency resolution and statement
checking, with coordinator integration and separate review. The
[dependency review](batch-6/environment-review.json) and
[lifecycle review](batch-6/lifecycle-review.json) record corrected findings and
reviewed hashes. The mathematical library itself is unchanged.

Focused checks passed: 45 import-plan/renderer tests, 50 dependency tests,
11 statement-interface tests and 138 integration tests. Actual pinned-Lean
fixtures reject newly added notation and unnamed topology instances which change
interpretation. Dependency mutation tests cover changed transitive source and
artifact bytes, restored mtimes, missing companions, path shadowing, parser
lookahead, configuration and native-library changes.

The full dependency probe resolved 1,153 roots and 12,366 modules, hashing about
8.6 GB in 33.96 seconds. The [complete acceptance record](batch-6/integration.json) passed:

| Invocation | Verification time | Large proof compilations | Interface compilations |
| --- | ---: | ---: | ---: |
| Fresh 454-witness baseline | 750.8 s | 3 | 1 |
| Good conditional-space addition | 93.2 s | 0 | 1 |
| Ordinary rerun | 75.9 s | 0 | 0 |

The baseline used an explicitly selected import plan excluding the 83 Good
promotion modules, with a full fresh kernel check under the new evidence
contract. Restoring Good's actual conditional space expanded the default import
catalogue while preserving the checked source bytes through the recorded plan.
The current-context check used today's complete canonical imports throughout.
An ordinary on-disk-content invocation then reproduced the current run without
an overridden renderer or supplied content object. All three non-import sources
match the independently checked full-catalogue bundle from `c791bcf8`.

The full Python suite passed: **1,282 tests in 334.1 seconds**, including content,
generated-source and strict/draft site checks. Canonical Lean, content and pin
inputs are unchanged, so the clean build and lint evidence from `c791bcf8` is
reused. The standalone Lean helper and new statement checks also passed their
real fixtures and complete-study acceptance. Refreshing the conditional
baseline link reused all three conditional batches, preserving 479 distinct
checked resolutions and 598 remaining candidates.

Most cache-hit time is dependency hashing. Verification and report generation
remain batch operations; use saved reports for repeated status/planning reads.
The next integration follows the [publication plan](publication-plan.md), while
two independent [Miller support parcels](metric-next-parcel.md) address the
separator/fresh-point and non-completeness obligations. These are active work,
not new study resolutions.

The previous mathematical checkpoint, `c791bcf8`, was pushed and its Checks and
Pages workflows passed. The six previously published studies remain unchanged;
publication of the current incomplete 28-property study is the next integration
item alongside reprioritising the two remaining metrizable patterns.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
