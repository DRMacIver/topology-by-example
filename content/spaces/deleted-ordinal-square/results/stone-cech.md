---
name: The whole ordinal square is the Stone–Čech compactification
status: lean
lean: TopologyByExample.DeletedOrdinalSquare.existsUnique_homeomorph_stoneCech
references:
- source: gillman-jerison
  locator: Problem 8L, p. 128
---
## Statement

There is a unique homeomorphism
$$\beta\Omega\longrightarrow W\times W$$
whose restriction to $\Omega$ is the specified inclusion into the square.

## Proof

The square $W\times W$ is compact Hausdorff. The deleted subspace is dense,
since its diagonal approaches the missing corner.

Let $f:\Omega\to Y$ be continuous, where $Y$ is compact Hausdorff.
The restriction $\alpha\mapsto f(\alpha,\alpha)$ has a limit $y\in Y$ as
$\alpha$ tends to $\omega_1$, by the
[extension property of the first uncountable ordinal](../../omega-one-plus-one/results/extension.md).
We show that $f$ tends to $y$ at the missing corner. Given a neighbourhood
$U$ of $y$, choose an open neighbourhood $V\subseteq U$ and a continuous
$g:Y\to[0,1]$ with $g(y)=0$ and $g=1$ outside $V$.
The function $g\circ f$ is
[constant on a deleted corner neighbourhood](tail-constancy.md).
Its value there is zero, because its values on the diagonal tend to $g(y)$.
Consequently $f$ maps that deleted neighbourhood into $V$.

Assigning value $y$ at the corner therefore extends $f$ continuously to the
whole square. The extension is unique because $\Omega$ is dense and $Y$ is
Hausdorff. The
[uniqueness of the Stone–Čech compactification](../../../theorems/stone-cech-compactification-unique.md)
now gives the required homeomorphism preserving the inclusion.
$\blacksquare$
