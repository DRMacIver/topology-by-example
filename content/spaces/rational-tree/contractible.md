---
value: true
status: lean
lean: TopologyByExample.RationalTree.contractible
---
## Proof

For $x=(k,f)$ let $a(x)$ be the minimum of $k$, zero and the elements
of the support of $f$, and set $h(x)=(a(x)-1,0)$.

*The map $h$ is continuous.* Let $y=(l,g)$ lie in the basic neighbourhood
of $x$ with $U=\mathbb Q$. Then $l\ge k\ge a(x)$, and $g(i)=f(i)=0$ for
$i<a(x)$, so $a(y)\ge a(x)$. Every neighbourhood of $h(x)$ contains all
points $(m,0)$ with $m\ge a(x)-1$, so it contains $h(y)$.

*The identity is homotopic to a constant.* All labels of $x$ with index
below $a(x)$ are zero and its level is at least $a(x)$, so every
neighbourhood of $h(x)$ contains $x$. It also contains $(0,0)$, since
$a(x)\le 0$. Thus $h(x)$ lies below both $x$ and $(0,0)$ in the
[specialisation preorder](../../glossary/specialisation-preorder.md).
By [homotopy by pointwise specialisation](../../theorems/pointwise-specialisation-homotopy.md),
$h$ is homotopic both to the identity and to the constant map with value
$(0,0)$. $\blacksquare$
