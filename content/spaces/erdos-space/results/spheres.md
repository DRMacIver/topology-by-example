---
name: Zero-dimensional metric spheres
status: lean
lean: TopologyByExample.ErdosSpace.sphere_zeroDimensional
references:
- source: erdos-1940
  locator: pp. 735–736
---
## Statement

For every $c\in E$ and $r\in\mathbb R$, the metric sphere
$\{x\in E:\|x-c\|_2=r\}$ is zero-dimensional.

## Proof

Send a point on the sphere to its rational coordinate sequence, regarded as
an element of $\mathbb Q^{\mathbb N}$ with the product topology. This map
is continuous. The [coordinate-and-norm convergence criterion](../../../theorems/l2-coordinate-norm-convergence.md)
shows that it induces the sphere's norm topology: coordinate convergence
gives coordinate convergence after subtracting $c$, and the norm of every
difference is the constant $r$. Thus those differences converge in norm.

The rationals have a clopen interval basis with irrational endpoints.
Products and subspaces of zero-dimensional spaces are zero-dimensional,
so the sphere is zero-dimensional. $\blacksquare$
