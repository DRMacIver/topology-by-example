---
name: '$\mathbb{Z}^{\mathbb{Z}}$ is homeomorphic to $\mathbb{N}^{\mathbb{N}}$'
status: lean
lean: TopologyByExample.BaireSpace.nonempty_homeomorph_int_pi_int
---
## Statement

The space $\mathbb{Z}^{\mathbb{Z}}$ of all functions from $\mathbb{Z}$ to $\mathbb{Z}$, with the
product topology of the discrete topology on $\mathbb{Z}$, is homeomorphic to
$\mathbb{N}^{\mathbb{N}}$.

## Proof

Fix a bijection $e \colon \mathbb{Z} \to \mathbb{N}$. Define
$h \colon \mathbb{Z}^{\mathbb{Z}} \to \mathbb{N}^{\mathbb{N}}$ by
$h(f)(n) = e(f(e^{-1}(n)))$, so $h(f) = e \circ f \circ e^{-1}$. It is a bijection, with
inverse $g \mapsto e^{-1} \circ g \circ e$.

A map into a product is continuous when each of its coordinates is. The $n$-th coordinate of
$h$ is the projection of $\mathbb{Z}^{\mathbb{Z}}$ to the coordinate $e^{-1}(n)$, which is
continuous, followed by $e$, which is continuous since $\mathbb{Z}$ is discrete. So $h$ is
continuous. The same argument, with $e^{-1}$ in place of $e$, shows that $h^{-1}$ is
continuous, so $h$ is a homeomorphism. $\blacksquare$
