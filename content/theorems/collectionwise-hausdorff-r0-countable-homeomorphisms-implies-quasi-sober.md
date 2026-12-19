---
name: Collectionwise Hausdorff R₀ spaces with countably many homeomorphisms are quasi-sober
kind: implication
hypotheses: [collectionwise-hausdorff, r0, countable-homeomorphism-group]
conclusion: quasi-sober
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.quasiSober_of_r0_countableHomeo
---
## Statement

Every [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$R_0$](../properties/r0.md) space with a
[countable homeomorphism group](../properties/countable-homeomorphism-group.md)
is [quasi-sober](../properties/quasi-sober.md).

## Proof

Every nonclosed point has a distinct topologically indistinguishable
partner by $R_0$. If there were infinitely many nonclosed points,
we could pick countably many disjoint such pairs, either within one
infinite class or from infinitely many classes. Swapping the members
of any subcollection of the pairs preserves every open set. This
would give uncountably many homeomorphisms.

A nonempty irreducible closed set $F$ contains at most one closed point, since
two distinct closed points form a closed discrete set and so have
disjoint open neighbourhoods. Thus $F$ is finite. It is the union of
the closures of its points, so irreducibility makes it one of these
closures. $\blacksquare$
