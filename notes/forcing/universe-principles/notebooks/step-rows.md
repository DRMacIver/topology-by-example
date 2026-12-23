# Notebook: rows where increasing towers have inseparable steps (Wip/StepRows)

Done: cell 10 Q (T and S). The poset codePoset of Forcing/RandomGuess keeps the rows of every relation whose
rows have at most two members (rowPreservingFor_codePoset); CodingRow reruns the iteration of
MillerModels/CodingModels with this extra clause.

Files, in order: FarPoints (one light set for the points outside N), NodeChoice, StepFusion (fusion with steps),
HitStep (one node with a member of H, by a second submodel which contains N), SetNames (reading of names),
CodePairs, CodingRow.

Requirements at time k: k%4 = 0 dense set, 1 point outside Y, 2 reading of name k/4, 3 member of H.

Rows of J without Lean, by method: 12/11 Q (P and not) one-sided coding (Wip/OneSidedCoding, another worker);
9 Q, 4 Q, 2B Q, 6B Q need new posets (property-B-proof-side-10/11); C with a Q-set excluded.

## Second part: one-sided label trees (Wip/StepRows2), stopped at the fusion lemma

For J in 9 Q and 4 Q (then 2B Q, 6B Q). No row is proved yet. Built with --wfail, no sorry:
Conditions (OneSided, oneConds, onePoset, OneValid with free width), Mix, Thin, Decide, Step, Fusion
(exists_oneSided_fusion_param: the steps may be confined to a set of conditions which is not in the submodel).
All are adapted from Forcing/CreatureQSet over the same Params.

To do, in order:
1. Proper, Homogeneous, Localize: rename as in the library files; in Localize assume (j+1) * W j <= c j at late j.
   exists_oneSided_fusion_param takes the set E of conditions; use E = oneConds for these.
2. The step for pairs (side-10 3.5, check-20 4.4, "possible under z"): work in a second submodel N' with N, H,
   the relation Gamma in it, E = conditions in N; F ranges over finite subsets of N' cap omega1.
   Then RowPreservingFor for HasPairRows as in Wip/StepRows/CodePairs.
3. Coding by the generic branch, old reals meagre, iterand (a67c offered these).
4. Rows: Miller for 9 Q; FiniteNorm for 4 Q (a31f: its rows of finite length).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
