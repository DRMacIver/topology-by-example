---
name: Zero-dimensional metric spheres
status: lean
lean: TopologyByExample.ErdosSpace.sphere_zeroDimensional
references:
- source: erdos-1940
  locator: pp. 735–736
---
## Statement

For every $c \in E$ and $r \in \mathbb{R}$, the metric sphere
$\{x \in E : \lVert x - c \rVert = r\}$ is zero-dimensional.

## Proof

Send each point on the sphere to its rational coordinate sequence, regarded as an element of $\mathbb{Q}^{\mathbb{N}}$ with the product topology. This map is injective and continuous. The [coordinate-and-norm convergence criterion](../../../theorems/l2-coordinate-norm-convergence.md) shows that it is a topological embedding: coordinatewise convergence of a sequence $(x^{(j)})$ to $x$ on the sphere gives coordinatewise convergence of $x^{(j)} - c$ to $x - c$, while every difference $x^{(j)} - c$ and $x - c$ has the constant norm $r$, so $x^{(j)} - c \to x - c$ in norm and hence $x^{(j)} \to x$ in norm.

The rationals $\mathbb{Q}$ are zero-dimensional (the open intervals with irrational endpoints form a clopen base). Products and subspaces of zero-dimensional spaces are zero-dimensional, so the sphere is zero-dimensional. $\blacksquare$
