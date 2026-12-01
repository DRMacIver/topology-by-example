---
name: Nonnormality under the continuum hypothesis
status: lean
lean: TopologyByExample.NovakSpace.not_normalSpace_of_ch
axioms: [ch]
references:
  - {source: van-douwen-1993-normal-products, locator: 'Section 3, p. 512'}
---
## Statement

Assuming the [continuum hypothesis](../../../axioms/ch.md), Novak's space is not normal.

## Proof

Use the notation $X=D\cup P$ from the definition. The principal points $D$ are open, so $P$ is closed in $X$. The set $P$ is dense in the remainder $\mathbb N^*=\beta\mathbb N\setminus D$: every nonempty basic open subset of the remainder is determined by an infinite set $A\subseteq\mathbb N$, and the construction selects an accumulation point of the principal points on $A$ in that same basic set. Moreover, $P$ is a proper subset of the remainder, since it is disjoint from its image under the involution.

Choose $p\in\mathbb N^*\setminus P$. Under CH, [butterfly wings](../../../theorems/stone-cech-butterfly-under-ch.md) at $p$ and the [extension obstruction](../../../theorems/butterfly-extension-obstruction.md) supply a continuous map $f:P\to[0,1]$ that cannot extend to $\mathbb N^*$.

If $X$ were normal, Tietze's theorem would extend $f$ to a continuous $h:X\to[0,1]$. Extend the restriction $h|_D$ over $\beta\mathbb N$. Its restriction to $X$ agrees with $h$, since both maps are continuous and $D$ is dense in $X$. Restricting this extension to $\mathbb N^*$ contradicts the choice of $f$. $\blacksquare$
