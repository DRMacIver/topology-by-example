---
name: Zero-dimensional Polish spaces with a countable homeomorphism group are finite
kind: implication
hypotheses: [completely-metrizable, second-countable, zero-dimensional, countable-homeomorphism-group]
conclusion: finite
status: lean
lean: TopologyByExample.HomeoGroups.polish_zeroDim_countableHomeo_finite
---
## Statement

Every [zero-dimensional](../properties/zero-dimensional.md), [completely
metrizable](../properties/completely-metrizable.md)
[second-countable](../properties/second-countable.md) space with a [countable homeomorphism
group](../properties/countable-homeomorphism-group.md) is [finite](../properties/finite.md).

## Proof

An infinite set of isolated points would give uncountably many permutations, obtained by
independently swapping disjoint pairs indexed by $\mathbb N$. To ensure these permutations extend,
first choose the set as follows.

If the set of isolated points is infinite and closed, take the whole set. Otherwise, assuming it
infinite, take the range of an injective sequence of isolated points converging to a nonisolated
point, using first countability. In either case every permutation extends by the identity. In the
sequence case the limit is the only accumulation point, and all but finitely many terms lie in
each of its neighbourhoods. The extended permutations contradict the group hypothesis.

Thus the isolated points form a finite clopen set. Its complement $Y$ is clopen and has no
isolated points. Its homeomorphism group inherits the group hypothesis by extension by the
identity. Being zero-dimensional and Hausdorff, $Y$ is punctiform. Thus $Y$ is [nowhere locally
compact](crowded-punctiform-countable-homeo-implies-nowhere-locally-compact.md).

As a closed subspace, $Y$ is completely metrizable. If nonempty it is [countable dense
homogeneous](nlc-zero-dim-polish-nonempty-implies-cdh.md). Hence it is
[countable](separable-cdh-countable-homeo-implies-countable.md) and therefore
[discrete](countable-not-discrete-not-cdh.md). This is impossible without isolated points, so $Y$
is empty. $\blacksquare$
