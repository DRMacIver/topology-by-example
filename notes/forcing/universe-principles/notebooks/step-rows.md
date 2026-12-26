# J with a Q-set by one-sided label trees

J holds in cell 10 with a Q-set, because the coding poset `codePoset` of `Forcing/RandomGuess` keeps the rows of every relation whose rows have at most two members (`rowPreservingFor_codePoset` in `Forcing/UnseparatedSteps/CodePairs`). In cells 12 and 11 with a Q-set it follows from the one-sided coding of `Forcing/OneSidedCoding`. Cells 9, 4, 2B and 6B with a Q-set need a new poset, that of [property-B-proof-side-10.md](../property-B-proof-side-10.md) and [-11](../property-B-proof-side-11.md). A Q-set is excluded in the cells with D.

The poset is in `lean/TopologyByExample/Wip/OneSidedLabels`: conditions of free width, mixing, thinning, deciding, one step and the fusion lemma `exists_oneSided_fusion_param`, whose steps may be confined to a set of conditions which is not in the submodel. It is adapted from `Forcing/CreatureQSet`, over the same `Params`.

What is missing for the rows, in order:

1. The step for pairs (part 10, 3.5, with [check 20](../property-B-check-20.md), 4.4, "possible under z"). Work in a second submodel N' which contains N, H and the relation Gamma; the conditions are those in N, and F ranges over the finite subsets of N' cap omega1. Then `RowPreservingFor` for `HasPairRows` follows as in `Forcing/UnseparatedSteps/CodePairs`.
2. In the localisation, assume (j+1) * W j <= c j at late j.
3. The rows, with Miller forcing for cell 9 and the finite norms of `Forcing/FiniteNorm` for cell 4.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
