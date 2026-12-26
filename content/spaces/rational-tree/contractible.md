---
value: true
status: lean
lean: TopologyByExample.RationalTree.contractible
---
## Proof

For $x=(k,f)$ let $a(x)$ be the minimum of $k$, zero and the elements
of the support of $f$. The map
$$
x\longmapsto (a(x)-1,0)
$$
is continuous. Indeed $a(y)\ge a(x)$ on the basic neighbourhood at $x$
with $U=\mathbb Q$, and on the all-zero branch every neighbourhood of a
point contains all higher points. Both $x$ and $(0,0)$ specialise to this
image. For either map, the identity or the constant map with value
$(0,0)$, keep that map at times $t<1$ and use the displayed map at
$t=1$. This is continuous since every open neighbourhood of the final
value contains the earlier value and the displayed map is continuous.
Thus the identity is homotopic to a constant. $\blacksquare$
