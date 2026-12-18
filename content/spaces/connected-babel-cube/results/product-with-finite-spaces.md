---
name: Absorbing countable products of connected finite T₀ spaces
status: lean
lean: TopologyByExample.ConnectedBabelCube.nonempty_homeomorph_prod
order: 4
---
## Statement

Let $(Y_k)_{k \in K}$ be a countable family of nonempty connected finite T₀ spaces. Then
$\mathcal{C} \times \prod_{k \in K} Y_k$ is homeomorphic to $\mathcal{C}$.

## Proof

The proof for the [Babel cube](../../babel-cube/results/product-with-finite-spaces.md) applies with
$\mathcal{K}$ in place of $\mathcal{F}$. The only additional point is that the spaces used there
stay connected: the chain $L_p$ is connected, since every nonempty open set contains $p$, and so is
the product $X \times L_p$ of connected spaces. So every countable product of nonempty connected
finite T₀ spaces in which each class of $\mathcal{K}$ occurs infinitely often is homeomorphic to
$\prod_{(X, n) \in \mathcal{K} \times \mathbb{N}} X$; for every finite $E \subseteq \mathcal{K}$
so is $\prod_{X \notin E} X$, and hence so are $\mathcal{C}$ and
$\mathcal{C} \times \prod_k Y_k$. $\blacksquare$
