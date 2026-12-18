---
name: The subspaces are the second-countable T₀ spaces
status: lean
lean: TopologyByExample.ConnectedBabelCube.nonempty_isEmbedding_iff
order: 2
---
## Statement

A space $X$ is homeomorphic to a subspace of $\mathcal{C}$ if and only if it is second countable
and T₀.

## Proof

The proof that
[the subspaces of the Babel cube are exactly the second-countable T₀ spaces](../../babel-cube/results/universal-embedding.md)
applies to $\mathcal{C}$. The space $\mathcal{C}$ is [second countable](../second-countable.md)
and [T₀](../spectral.md). In the other direction that proof embeds a second-countable T₀ space in
$S^{\mathbb{N}}$, where $S$ is the Sierpiński space, and uses a homeomorphism
$\mathcal{B} \times S^{\mathbb{N}} \to \mathcal{B}$. The Sierpiński space is connected, since its
nonempty open sets both contain $1$, so [the absorption result](product-with-finite-spaces.md)
gives a homeomorphism $\mathcal{C} \times S^{\mathbb{N}} \to \mathcal{C}$ in the same way.
$\blacksquare$
