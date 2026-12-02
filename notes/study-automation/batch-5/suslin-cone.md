# Parcel: Cantor cone with Suslin height

Completed and promoted with the direct `binary-souslin-tree` context,
not a formal diamond implication. See [source audit](suslin-source-coverage.md),
[promotion map](promotion-map.json), and [checked evidence](integration-2.json).
The assignment below is retained as the original brief.

Read the candidate registry, staged cone and the source-checked package in
`notes/literature-index/theorem-hunt/summary.json`, together with the applicable
agent reference documents. Reuse existing D3/C3 Suslin-line work before
developing more order theory. Own the existing D3 and C3 Wip dependencies
needed by this construction, `lean/TopologyByExample/Wip/SuslinCantorCone*.lean`,
`staging/theory/d3/`, `staging/spaces/suslin-cantor-cone/`,
`staging/theory/study-suslin-cone/` and `work/study-suslin-cone/`.
No other worker owns those files. Preserve unrelated unfinished C3 work.

The expected cone pattern is `1111111111100000000100000001` under diamond.
First audit the existing Suslin-line endpoint and its assumptions. A
nondegenerate closed bounded interval supplies compact connected height;
the whole D3 line is noncompact. Collapse the bottom of Cantor space times
that interval. Prove compact Hausdorff, connected, totally path disconnected,
not locally connected, and perfectly normal; expose enough named endpoints
for deduction to recover the study profile. Also return the direct Suslin
line profile if its existing proof is complete. Do not count expected rows.

Reuse the canonical closed-set collapse and closed-image normality machinery.
The generic pathless cone uses a fixed lexicographic height, so verify its
interface before adapting it. For perfect normality use the countable Cantor
base and F-sigma opens of the ccc ordered interval, followed by the closed
quotient map. Avoid duplicate Suslin or quotient implementations.

Deliver substantial checked topology/profile packages and scratch-generated
content checks. Use targeted warm endpoint builds only; no global tests,
cache cleaning or Git mutations. Keep a resumable notebook. Topological
existence cannot be an unproved axiom. A necessary established combinatorial
theorem can be proposed as a precisely stated, cited deferred proof under
the owner's policy; coordinate any new shared assumption with the root.

This brief was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
