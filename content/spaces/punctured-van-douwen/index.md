---
name: Proper dense subspace of van Douwen’s space
family: van-douwen-subspaces
hypothesis: [proper, dense]
hypothesis_phrase: '$S$ is a proper dense subset of $X$'
witness: {d: TopologyByExample.MADSlicing.labelledFamily, S: TopologyByExample.VanDouwen.punctured}
witness_proofs:
  proper: TopologyByExample.VanDouwen.punctured_ne_univ
  dense: TopologyByExample.VanDouwen.dense_punctured
example: the complement of zero in van Douwen’s space
example_name: the punctured van Douwen space
construction: base
lean:
  module: TopologyByExample.Spaces.VanDouwenSubspaces
forms:
  subject: a proper dense subspace of van Douwen’s space
---
## Definition

Take a [subspace of van Douwen’s space](../../families/van-douwen-subspaces/index.md)
which is both proper and dense. For example, delete $0$.
The complement of this point is open since the ambient space is
[$T_1$](../van-douwen-space/t1.md). It is nonempty and hence dense by
[hyperconnectedness](../van-douwen-space/hyperconnected.md).

## Description

The subspace is [Fréchet–Urysohn](../../families/van-douwen-subspaces/values/frechet-urysohn.md)
and has a [KC square](../../families/van-douwen-subspaces/values/kc-square.md).
It is [not sober](../../families/van-douwen-subspaces/values/not-sober.md)
and is [nowhere locally compact](../../families/van-douwen-subspaces/values/nowhere-locally-compact.md).
It has [property $\alpha_4$](../../families/van-douwen-subspaces/values/alpha-4.md)
but [fails $\alpha_3$](../../families/van-douwen-subspaces/values/not-alpha-3.md).
