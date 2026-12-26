---
name: Paths escaping a compact exhaustion obstruct fixed points
kind: general
concerns:
  properties: [completely-regular, k1-space, fixed-point-property]
status: lean
lean: TopologyByExample.FixedPointProperty.not_of_escaping_paths
---
## Statement

Let $X$ be a [completely regular](../properties/completely-regular.md)
[$k_1$-space](../properties/k1-space.md). Let $F_n$ be closed sets such
that every compact subset is contained in $F_n$ for all sufficiently
large $n$. Suppose there are points $x_n$ and paths from $x_n$ to
$x_{n+1}$ missing $F_n$. Then $X$ fails the
[fixed-point property](../properties/fixed-point-property.md).

## Proof

Concatenate the paths to give $\gamma:[0,\infty)\to X$, traversing
the $n$th path on $[n,n+1]$. By complete regularity and compactness
of this path image, take $u_n:X\to[0,1]$ continuous, equal to one
on the image and zero on $F_n$. Indeed, take functions separating
individual points of the image from $F_n$, truncate them to equal
one on neighbourhoods of those points and take a finite maximum.

The sum $g=\sum_{n\ge 0}(n+1)u_n$ restricts to a finite sum on every
compact set and is therefore continuous. If $\gamma(g(x))=x$, put
$n=\lfloor g(x)\rfloor$. Then $x\in\gamma([n,n+1])$, whence
$g(x)\ge n+1$, a contradiction. $\blacksquare$
