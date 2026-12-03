---
name: Zero-dimensional metric spheres
status: lean
lean: TopologyByExample.CompleteErdos.sphere_zeroDimensional
---
## Statement

For every $c \in E_c$ and $r \in \mathbb{R}$, the sphere $S = \{x \in E_c : \lVert x - c \rVert_2 = r\}$ is zero-dimensional.

## Proof

Give $A$ the subspace topology from $\mathbb{R}$ and $A^{\mathbb{N}}$ the product topology, and consider the coordinate map $\Phi : S \to A^{\mathbb{N}}$ sending $x$ to $(x_i)_{i \in \mathbb{N}}$. Because every coordinate projection on $H$ is continuous, $\Phi$ is continuous, and it is injective. Both $S$ and $A^{\mathbb{N}}$ are metrizable, so to see that $\Phi$ is a topological embedding it suffices to check sequential convergence. If $(x^{(n)})$ is a sequence in $S$ with $\Phi(x^{(n)}) \to \Phi(z)$ in $A^{\mathbb{N}}$ for some $z \in S$, then $x^{(n)} - c$ converges coordinatewise to $z - c$, while $\lVert x^{(n)} - c \rVert_2 = r = \lVert z - c \rVert_2$ for every $n$. By the [coordinate-and-norm convergence criterion](../../../theorems/l2-coordinate-norm-convergence.md), $x^{(n)} - c \to z - c$ in norm, so $x^{(n)} \to z$ in $S$. Thus $\Phi$ embeds $S$ homeomorphically into $A^{\mathbb{N}}$.

The countable subspace $A \subseteq \mathbb{R}$ is zero-dimensional, because intersections of $A$ with open intervals having irrational endpoints form a clopen base. Products and subspaces of zero-dimensional spaces are zero-dimensional, so $A^{\mathbb{N}}$ and hence $S$ are zero-dimensional. $\blacksquare$
