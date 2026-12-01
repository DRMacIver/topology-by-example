---
name: A σ-locally finite base in a space with the countable chain condition is countable
kind: implication
hypotheses: [countable-chain-condition, sigma-locally-finite-base]
conclusion: second-countable
status: lean
lean: TopologyByExample.secondCountableTopology_of_sigmaLocallyFiniteBase_of_ccc
---
## Statement

A space that satisfies the [countable chain condition](../properties/countable-chain-condition.md)
and has a [σ-locally finite base](../properties/sigma-locally-finite-base.md) is
[second countable](../properties/second-countable.md).

## Proof

Write the base as a countable union of locally finite families. Discard the
empty set, which contributes no neighbourhoods. Fix one of the families
$\mathcal B_n$. By local finiteness, every nonempty open set contains a nonempty
open subset meeting only finitely many members of $\mathcal B_n$.

By Zorn's lemma, choose a maximal pairwise disjoint family of such open subsets.
Its union is dense, since any nonempty open set disjoint from the union would
contain a further member that could be added. The family is countable by the
countable chain condition. Each of its members meets only finitely many sets
in $\mathcal B_n$, and every set in $\mathcal B_n$ meets the union because it
is nonempty and open. Thus $\mathcal B_n$ is countable. Taking the union over
$n$ gives a countable base. $\blacksquare$

In particular, a separable space with a σ-locally finite base is second countable,
since [separability implies the countable chain condition](separable-implies-countable-chain-condition.md).
