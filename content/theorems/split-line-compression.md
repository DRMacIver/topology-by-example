---
name: 'Compression of a split subspace is decided by its doubled labels'
kind: general
concerns:
  properties: [small-diagonal, separable-compression, lindelof, gdelta-diagonal, submetrizable]
status: lean
lean: TopologyByExample.SplitLuzin.classification_tfae
---
## Statement

Let $S\subseteq\mathbb R$. For a [Lindelöf](../properties/lindelof.md)
subspace $A$ of the [split refinement](split-line-omega-covers.md)
$T(S)$ the following are equivalent.

1. $A$ has a [small diagonal](../properties/small-diagonal.md).
2. Only countably many $s\in S$ have both copies $s^-,s^+$ in $A$.
3. $A$ admits a [separable compression](../properties/separable-compression.md).
4. $A$ is [submetrizable](../properties/submetrizable.md).
5. $A$ has a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md).

## Proof

Apply the [pair theorem](split-line-small-diagonal-maps.md) to the
identity of $A$ for the first implication. For the next let $D$
be the countable set of doubled labels. The cut $L_s$ consisting
of $s^-$ and all points with label below $s$ is clopen. The map
$$
x\longmapsto\left(p(x),(\mathbf1_{L_s}(x))_{s\in D}\right)
\quad\text{into}\quad \mathbb R\times\{0,1\}^D
$$
is continuous and injective, where $p$ is the label map. This gives
a compression even without Lindelöfness. The remaining implications
follow from [submetrizability of compressible spaces](separable-compression-implies-submetrizable.md),
the [diagonal theorem for submetrizable spaces](submetrizable-implies-gdelta-diagonal.md)
and the [small diagonal theorem](gdelta-diagonal-implies-small-diagonal.md). $\blacksquare$
