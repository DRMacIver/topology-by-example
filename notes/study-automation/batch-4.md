# Batch 4: use the textbook construction leads

The owner requested integration of the useful material from the textbook theorem
hunt, and staged records for plausible partial-match spaces. This batch follows
the [ranked source handoff](../literature-index/theorem-hunt/summary.json).
The baseline is 1,077 candidates, 436 checked ZFC witnesses, five additional
checked conditional witnesses, and 636 patterns without a checked resolution.
The source hunt found no new universal exclusions.

## Scope and ownership

Three substantial proof parcels run in parallel:

1. Expose Katětov's product obstruction for a nondiscrete Fréchet–Urysohn or
   first-countable factor, in both orientations. Existing spaces give three
   prospective patterns.
2. Construct the long lexicographic sum of copies of the lexicographic Hilbert
   cube with its last point removed, and its compact final-endpoint extension.
   Their product and existing operators give four prospective patterns.
3. Construct the uniform cone with lexicographic Hilbert cube height over
   Rudin's Dowker space. Register reusable transfer rules. Its direct profile
   and a product give two prospective patterns.

Workers own disjoint Wip and staging paths and run warm endpoint builds, lint,
generated clause checks and exact witness checks. The coordinator reviews,
promotes, updates the tracked recipes, and runs one combined finishing gate.
No CI wait is part of execution. The older conditional universe repair and
open-extension parcel remain preserved for the next coherent study batch.

## Partial profiles and candidate records

The owner's policy change permits unknown space properties without a placeholder
file or an invented open-problem record. New spaces focus on the 28 study
properties; intermediate facts are proved when useful. Publication retains
verified partial profiles, shows other values as currently unknown, and keeps
researched open questions distinct. Source claims remain excluded from verified
deduction. A study certificate must still justify every coordinate it uses.

The [candidate registry](../../staging/candidates.json) preserves expected exact
targets separately from asserted facts. Solomon's scattered space and Good's
manifold have staged, cited source claims. The additional Solomon endpoint
arguments are [research obligations](solomon-candidate.md), not proved facts.
The Cantor cone with Suslin height has a staged construction but no claimed
properties: the cone is our proposed assembly of source components. It requires
a compact interval in the staged Suslin line, not compactness of that whole line.
Good's record retains constructibility; its unformalised axiom description is
also staged. Neither its topological construction nor that assumption enters
the verified library at this checkpoint.

## Verification record

The complete certificate passed: **445 checked ZFC patterns**, with the earlier
five conditional resolutions retained, leaving **627** without a checked
resolution. All nine anticipated targets are new relative to the baseline and
none of the old patterns was lost. The three generated modules passed without
warnings in 705.382 seconds. Fresh generation from only tracked recipes took
7.115 seconds and reproduced identical sources and manifest. A checked replay
took 10.877 seconds and reused the compiled proof bundle. A bounded search
of 3,000 further constructions took 3.676 seconds and added no further pattern.

Independent mathematics/prose review approved all three packages. Separate
policy review caught and helped fix browser verification errors for partial and
conditional profiles, including composed witnesses whose known facts absorb
another factor's unknown facts. Missing values never count as false or as proved
claims. See the [review](batch-4/review.json), [pattern comparison](batch-4/pattern-audit.json)
and [certificate evidence](batch-4/verification.json).

The library was rebuilt from cleared project outputs. Four line-length warnings
introduced by longer canonical names were corrected and the affected modules
rebuilt; `lake build --wfail` and full environment lint pass. The single full
Python run passed 1,172 tests, with four failures: three tests required the old
complete-profile policy, and one bibliography entry repeated its year. After
correction, all 24 affected derived/family/browser tests passed, and all 40 real-site
and staged-assumption tests passed, including strict and draft builds. Earlier
focused policy tests covered 204 cases. No second full suite, duplicate
certificate compilation or CI wait was needed.

The two new canonical spaces intentionally retain 17 currently unknown main
properties outside the study. The existing 16 researched questions remain
distinct. Three further constructions remain staged candidates: Solomon's
scattered space, the Cantor cone with Suslin height, and Good's manifold.
They add no formal study credit until their missing proofs are supplied.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
