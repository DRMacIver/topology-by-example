---
name: The original open subspace of an extension by an asymmetric suspension
kind: transfer
operator: circle-extension
clauses:
  - [~result.empty-space-property]
  - [~result.alpha-4, arg1.alpha-4]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
status: lean
lean: TopologyByExample.CircleExtension.openEmbedding
lean_proof: >-
  ⟨TopologyByExample.CircleExtension.not_empty,
  TopologyByExample.CircleExtension.alphaFour,
  TopologyByExample.CircleExtension.cardinal⟩
---
## Statement

The [extension by an asymmetric suspension](../operators/circle-extension.md)
of $X$ is nonempty and contains $X$ as an open subspace. If the
extension has [property $\alpha_4$](../properties/alpha-4.md) or
[cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md),
so does $X$.

## Proof

The extra summand $\{\ast\}$ supplies a point. The inclusion of
$X$ into its open extension, the inclusion of that summand into
the disjoint sum, and the inclusion of the sum into its asymmetric
suspension are all open embeddings. Both properties pass to subspaces.
For $\alpha_4$, a convergent set chosen in the union of the given
sets still lies in the subspace and converges there. $\blacksquare$
