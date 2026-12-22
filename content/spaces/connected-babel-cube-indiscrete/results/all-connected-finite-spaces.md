---
name: The product of all connected finite spaces
status: lean
lean: TopologyByExample.FullConnectedBabelCube.nonempty_homeomorph_prod
order: 1
---
## Statement

Let $\mathcal{K}'$ be a set of representatives of the homeomorphism classes of nonempty connected
finite spaces. Then $\prod_{X \in \mathcal{K}'} X$ is homeomorphic to $\mathcal{C} \times I$.

## Proof

The proof that
[the product of all nonempty finite spaces is homeomorphic to $\mathcal{B} \times I$](../../babel-cube-indiscrete/results/all-finite-spaces.md)
applies with $\mathcal{K}'$ in place of $\mathcal{F}'$, $\mathcal{C}$ in place of $\mathcal{B}$
and the [absorption result for the connected cube](../../connected-babel-cube/results/product-with-finite-spaces.md)
in place of that for the Babel cube. The additional points are these. The indiscrete spaces $I_n$
are connected, so they are members of $\mathcal{K}'$, and every class of $\prod_X X$ again has
$\mathfrak{c}$ points. For a connected $X$ the space $Q(X)$ of its classes is connected, as a
continuous image of $X$. For a nonempty connected finite T₀ space $T$ the spaces $T \times I_n$
are connected, as products of connected spaces, so every such $T$ occurs as $Q(X)$ for infinitely
many $X \in \mathcal{K}'$. So $\prod_X Q(X)$ is a countable product of nonempty connected finite T₀
spaces in which every homeomorphism class of such spaces occurs infinitely often, and it is
homeomorphic to $\mathcal{C}$. $\blacksquare$
