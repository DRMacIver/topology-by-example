---
name: Second-countable Hausdorff σ-compact punctiform Baire spaces with an abelian homeomorphism group are finite
kind: implication
hypotheses: [punctiform, t2, second-countable, baire, sigma-compact, abelian-homeomorphism-group]
conclusion: finite
status: lean
lean: TopologyByExample.HomeoGroups.baire_punctiform_abelian_finite
---
## Statement

Every [second-countable](../properties/second-countable.md) [Hausdorff](../properties/t2.md)
[$\sigma$-compact](../properties/sigma-compact.md) [punctiform](../properties/punctiform.md)
[Baire](../properties/baire.md) space with an [abelian homeomorphism
group](../properties/abelian-homeomorphism-group.md) is [finite](../properties/finite.md).

## Proof

An infinite set of isolated points would give two noncommuting transpositions with one common
point. To ensure these permutations extend, first choose the set as follows.

If the set of isolated points is infinite and closed, take the whole set. Otherwise, assuming it
infinite, take the range of an injective sequence of isolated points converging to a nonisolated
point, using first countability. In either case every permutation extends by the identity. In the
sequence case the limit is the only accumulation point, and all but finitely many terms lie in
each of its neighbourhoods. The extended permutations contradict the group hypothesis.

Thus the isolated points form a finite clopen set. Its complement $Y$ is clopen and has no
isolated points. Its homeomorphism group inherits the group hypothesis by extension by the
identity. Hence $Y$ is [nowhere locally
compact](crowded-punctiform-abelian-homeo-implies-nowhere-locally-compact.md).

As a closed subspace $Y$ is $\sigma$-compact, and as an open subspace it is Baire. Its compact
subsets are closed with empty interior, so $Y$ is a countable union of nowhere dense subsets of
itself. Thus $Y$ is empty. $\blacksquare$
