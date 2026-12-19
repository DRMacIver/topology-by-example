---
name: Weak P-points under injections
kind: general
concerns:
  properties: []
  spaces: [stone-cech-remainder]
status: lean
lean: TopologyByExample.Watson.push_weak
---
## Statement

If $f:\mathbb N\to X$ is injective and $p$ is a [weak $P$-point](weak-p-point-projection.md)
of the [remainder of the naturals](../spaces/stone-cech-remainder/index.md),
then $f_*p$ is a weak $P$-point of the remainder of the discrete set $X$.

## Proof

Here $A\in f_*p$ means $f^{-1}(A)\in p$.
The inverse image of a finite set is finite, so $f_*p$ is free.
Take a countable family of other free ultrafilters on $X$ and
a left inverse $g$ of $f$. For each member $q$ containing the range,
$f_*(g_*q)=q$ since $f\circ g$ agrees with the identity there.
Thus $g_*q$ is free and different from $p$. A member of $p$ avoiding
all these $g_*q$ has image in $f_*p$ and in none of the given
ultrafilters. Those missing the range automatically miss the image. $\blacksquare$
