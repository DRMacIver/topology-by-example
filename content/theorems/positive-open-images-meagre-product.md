---
name: 'A difference map criterion for meagre products'
kind: general
concerns:
  properties: [baire, second-category]
  operators: [product]
status: lean
lean: TopologyByExample.BooleanSierpinski.meagre_product
---
## Statement

Let $f:X\to\mathbb R$ and $g:Y\to\mathbb R$ be continuous.
Suppose both send nonempty open sets to sets of positive outer
measure. If $f[X]-g[Y]$ is meagre in the line then the
[product](../operators/product.md) $X\times Y$ is meagre in itself.

## Proof

Write $h(x,y)=f(x)-g(y)$. Every nonempty open set in $X\times Y$
contains a nonempty open rectangle $U\times V$. Put
$A=\overline{f[U]}$ and $B=\overline{g[V]}$. Both have positive
measure. For some $t$, the set $E=\{b\in B:t+b\in A\}$ has
positive measure, by Fubini's theorem applied after the shear
$(t,b)\mapsto(t+b,b)$.

By Steinhaus's theorem $E-E$ contains a neighbourhood of zero.
Thus $A-B$ contains a neighbourhood of $t$. Since
$A-B\subseteq\overline{h[U\times V]}$, the closure of the image
of every nonempty open set has nonempty interior.

The inverse image of a closed nowhere dense set is therefore
closed with empty interior. Covering the meagre range of $h$ by
countably many such sets proves the claim. $\blacksquare$
