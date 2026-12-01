# Misra pair: statement and exposition audit

This is the separate mathematical pass over the staged E₀ and deleted-sheet pages. The source construction was checked against Misra, Example 3.1, printed p. 352, as recorded in the construction plan. This audit does not treat source assertions as proofs.

## Construction and separation

The definition of E₀ matches `MisraE0.OpenCondition`: independent countable cell exceptions on each sheet of each row, and a bounded initial segment of rows excluded at an apex. The exceptions are not incorrectly required to form a countable set across all rows. The subspace deletes precisely one apex and its sheet of cells, retaining every row point. `isClosed_keep` proves the closedness stated in its definition.

The E₀ Hausdorff proof uses row neighbourhoods, single-sheet tails, and isolated cell singletons. Its semiregularity proof uses clopen neighbourhood refinements at row points and `apexPart` at apices. The non-Urysohn proof makes the closures of the two apex neighbourhoods meet at a sufficiently high row point. All three page conclusions match the instances or named declarations.

For the subspace, the total-separation proof uses a non-apex point of each distinct pair and traces of ambient clopen neighbourhoods. Its non-semiregularity proof uses relative interior of relative closure, not ambient closure. The extremal-disconnectedness obstruction splits one row into two uncountable cell sets. Both closures contain the row point; if one closure were open it would meet the other cell set, contradicting their disjointness and openness. The Lean proof uses the equivalent disjoint-closures theorem.

## Remaining properties

Both scatteredness pages consider cells, row points, and apices in order; the subspace statement has only one apex. Both metacompactness pages give a point-finite refinement: at most two apex members for E₀, one for the subspace, one row member, and one cell singleton can contain a point. The subspace Lean instance alternatively obtains the same conclusion from its closed embedding into E₀.

Both ccc failures use one uncountable row of isolated cells. Both pseudocompactness pages cite the existing countable-closed-subset theorem for T₁ P-spaces and the closed-isolated-set obstruction. Hausdorffness supplies the required T₁ assumption; regularity is never assumed. Countable paracompactness fails by the decreasing-closed-row-set argument audited separately in the construction plan. This is consistent with the positive metacompactness result, since point-finite refinements need not be locally finite.

Each cardinality result states exactly `#X = aleph 1`. The upper bound and four conditional cases per space apply the existing ordinal-cardinality lemmas to that equality. Neither construction assumes CH. Countably many open-set intersections in the subspace are justified by the linked P-space subspace theorem.

The direct values derive all 57 main properties of each space. No values are copied from a source layer. The source comparator reports no disagreements. The index descriptions link only to established properties or the other space's definition. No claim of novelty is made for any of these results.

## Verification

Both staged content checks pass, with only the expected Wip-module promotion notice before the modules were moved. The five final-place modules and the real generated scratch check compile successfully. Both records have been promoted in the worktree. Both complete signatures differ from all 218 earlier spaces under CH and under its negation. The clean Lean build passed with no warnings, and lint passed. Content validation, both generator checks, all 658 Python tests and the strict site build passed (1,539 pages). All 34 rendered proof links resolve to declaration anchors; the 30 local content links and both spaces’ displayed Misra and π-Base citations were checked. The database has 220 spaces and 813 theorems, with no new open cells or source differences.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
