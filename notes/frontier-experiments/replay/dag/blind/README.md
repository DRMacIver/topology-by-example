# Blind audit of three 10,000-question portfolios

These are frozen evaluation sets. Keep the questions with answers for the comparison. For reuse, filter rows graded T or A and screen replacements again. All sketches are informal and no independent mathematical grading or literature search was performed.

## Protocol

Use the post-shadow Dec 23 graph from the parent study, sink-oriented maximum antichain, seed zero, narrow near-witness cosine, both implication cones and a cap of ten per MinHash bucket. Only the minimum profile completeness for rejecting SAT-compatible questions varies. Codes 95 and 98 are percentages. Code 101 disables the veto. Threshold changes recompute the maximum antichain. The portfolios need not nest. Each has 10,000 distinct representatives, no comparable pair in the recorded graph and no direct implication between selected triples found by the extra native equiv3 check with twelve fixed spaces. This is a bounded check.

Order the full reserve with NumPy seed 423709. Take the first 100 portfolio members separately for each setting. This is uniform sampling without replacement within a setting. Merge shared questions and shuffle with Python seed 312478. Review the resulting 198 signed triples in one pass without the key, levels or query results. The reviewer is the same model that worked on the generator and has access to prior examples. The masking covers the arm labels only. T indicates an immediate argument given the earlier notebook, A a short argument needing additional work, and a dash no quick answer recorded. Prior familiarity, grading errors and review order can affect labels. No uniform serious solver budget was used. Run the original engine separately at depth four (4,096 nodes, 1,500 candidates, 12,000 prover nodes, 10 seconds). All 198 returned clean misses, including questions answered informally. Ratings were saved before joining the arm key.

## Results

| Threshold | T | A | No quick answer | Approximate 95% Wilson interval for T |
|---|---:|---:|---:|---:|
| 95% | 8 | 7 | 85 | 4.1–15.0% |
| 98% | 9 | 10 | 81 | 4.8–16.2% |
| Off | 8 | 9 | 83 | 4.1–15.0% |

The 95/98, 95/off and 98/off overlaps are 39, 36 and 57 sampled questions respectively, and 4,243, 3,283 and 5,408 portfolio questions. Do not treat the 300 memberships as independent. Across 198 distinct questions the split was 17/16/165. Wilson intervals describe marginal sampling noise with ratings held fixed, ignoring the small finite population correction. The exploratory difference intervals in results use shared exponential weights on unique questions and renormalise within setting for 10,000 iterations. They are a sensitivity analysis, not exact design-based confidence intervals or a test of equivalence.

In the unrestricted set 5,351/10,000 members had a compatible profile at least 95% complete. In its random sample 4/50 of those were near-trivial, as were 4/50 among the others. Accessible answers were 6/50 and 3/50 respectively. The sample provides no precise guarantee of a rate below 10%. The upper tail still needs an independently budgeted study.

## Files

audit.csv joins each statement, settings, rating, reason and query result. strata.csv includes both disjoint bands and a combined 95-to-101 row. The three portfolio files mark audit results even for a row drawn only in another arm. Use the thresholds column in audit.csv for the actual sample. No grade means unsampled, while a dash is a reviewed miss. Max coverage is the number of properties out of 313 and -1 indicates no compatible profile. The historical figures come separately from the parent 0summary.csv, using five seeds and the Dec 18 frontier. They measure recorded co-resolution through Dec 23.

The scripts use the frozen parent replay caches. Run trial.py 1, drawtrial.py 1, deeptrial.py for each shard 0 to 4, then grade.py and reporttrial.py 1 in work/replay/dag. Use the replay NumPy environment except for the query engine shards. The saved ratings are the manual input to grade.py. This package contains results and analysis code, not the entire cached replay environment.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
