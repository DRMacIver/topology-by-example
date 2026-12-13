---
name: Zero-dimensional Polish spaces with a torsion homeomorphism group are finite
kind: implication
hypotheses: [completely-metrizable, second-countable, zero-dimensional, torsion-homeomorphism-group]
conclusion: finite
status: lean
lean: TopologyByExample.HomeoGroups.polish_zeroDim_torsion_finite
---
## Statement

Every [zero-dimensional](../properties/zero-dimensional.md), [completely
metrizable](../properties/completely-metrizable.md)
[second-countable](../properties/second-countable.md) space with a [torsion homeomorphism
group](../properties/torsion-homeomorphism-group.md) is [finite](../properties/finite.md).

## Proof

An infinite set of isolated points would give a permutation of infinite order, given by the shift
on a subset indexed by $\mathbb Z$. To ensure these permutations extend, first choose the set as
follows.

If the set of isolated points is infinite and closed, take the whole set. Otherwise, assuming it
infinite, take the range of an injective sequence of isolated points converging to a nonisolated
point, using first countability. In either case every permutation extends by the identity. In the
sequence case the limit is the only accumulation point, and all but finitely many terms lie in
each of its neighbourhoods. The extended permutations contradict the group hypothesis.

Thus the isolated points form a finite clopen set. Its complement $Y$ is clopen and has no
isolated points. Its homeomorphism group inherits the group hypothesis by extension by the
identity. Being zero-dimensional and Hausdorff, $Y$ is punctiform. Thus $Y$ is [nowhere locally
compact](crowded-punctiform-torsion-homeo-implies-nowhere-locally-compact.md).

As a closed subspace, $Y$ is completely metrizable. If nonempty it is [countable dense
homogeneous](nlc-zero-dim-polish-nonempty-implies-cdh.md). By the [discreteness
theorem](separable-t1-cdh-torsion-implies-discrete.md), it is discrete. This is impossible without
isolated points, so $Y$ is empty. $\blacksquare$
