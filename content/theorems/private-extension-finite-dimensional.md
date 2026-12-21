---
name: Covering dimension in a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: finite-dimensional
status: lean
lean: TopologyByExample.PrivateExtension.finiteDimensional_iff
---
## Statement

The [private extension](../operators/private-extension.md) of $X$ is
[finite-dimensional](../properties/finite-dimensional.md) if and only if
$X$ is. In fact the same bounds on covering dimension hold on both spaces.

## Proof

Fix a dimension bound $n$.

*From the original space to the extension.* Restrict a finite open cover
to $X$ and shrink it there with multiplicity at most $n+1$. Expand each
member of the shrinking by adding both leaves at every point it contains.
An open set contains the expansion of its trace, so this gives a
shrinking of the original cover. At each leaf the multiplicity equals
that at its original point.

*From the extension to the original space.* Expand a finite open cover
of $X$, shrink it in the extension and restrict the shrinking to $X$.
This too preserves the bound $n+1$ on multiplicity. $\blacksquare$
