---
name: Noncontractible compact connected CW H-spaces have Euler characteristic zero
kind: implication
hypotheses: [cw-complex, compact, connected, h-space, ~contractible]
conclusion: euler-characteristic-zero
status: lean
lean: TopologyByExample.CWComplexes.cw_compact_connected_hSpace_not_contractible_eulerZero
---
## Statement

Every [compact](../properties/compact.md) [connected](../properties/connected.md)
[CW-complex](../properties/cw-complex.md) that
[admits an H-space structure](../properties/h-space.md) and is not
[contractible](../properties/contractible.md) has
[Euler characteristic zero](../properties/euler-characteristic-zero.md).

## Proof

Let $X$ be such an H-space. It is path connected, and compactness makes
its cell structure finite. Over any field $k$, its homology is therefore
finite-dimensional in total, and the alternating sum of its dimensions is
the same integer $\chi(X)$, by the cellular chain complex.

*The trace argument.* Suppose that $m$ is the least positive degree with
$H_m(X;k)\ne 0$. Choose $z$ in this group and a linear functional $u$ with
$u(z)=1$, extended by zero in all other degrees. Write $1$ for the class
of a point and $\Delta$ for the homology diagonal, using the Künneth
isomorphism. By degree and the two projection identities,
$$
\Delta z=z\otimes 1+1\otimes z.
$$
Let $M$ be left multiplication by $z$ using the H-space product and put
$D=(u\otimes\mathrm{id})\Delta$. Naturality of the diagonal gives
$$
DM=\mathrm{id}+(-1)^m MD.
$$
Indeed, expand $\Delta(zx)=\Delta(z)\Delta(x)$ using the graded tensor
product. In the first term only degree zero in the first factor of
$\Delta(x)$ contributes, yielding $x$. In the second term only degree
$m$ contributes there, and passing $z$ across that factor introduces
the sign $(-1)^{m^2}=(-1)^m$. Only the unit laws are needed.

Take the alternating sum of traces. The trace of $DM$ in degree $n$
equals the trace of $MD$ in degree $n+m$. The two sums cancel after the
degree shift, so $\chi(X)$ maps to zero in $k$.

*Detecting torsion.* This proves the claim over $\mathbb Q$ unless $X$ is
[rationally acyclic](../properties/rationally-acyclic.md). In that case
$\chi(X)=1$, so the same argument rules out positive homology over every
prime field. Each positive integral homology group is finite by finite
generation and rational acyclicity. Reduction modulo $p$ shows that
multiplication by $p$ is surjective on it for every prime $p$, forcing
the group to vanish.

Thus $X$ is [acyclic](../properties/acyclic.md) and
[simply connected](cw-compact-rationally-acyclic-h-space-implies-simply-connected.md).
It follows that $X$ is
[aspherical](acyclic-simply-connected-implies-aspherical.md) and hence
[contractible](cw-simply-connected-aspherical-implies-contractible.md),
contrary to hypothesis. $\blacksquare$
