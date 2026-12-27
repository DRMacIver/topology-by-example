---
name: Approaching a path endpoint through a nondense set
kind: general
concerns: {properties: [t1, path-connected, contractible]}
status: lean
lean: TopologyByExample.CommonLimit.nondense_sequence_of_path
---
## Statement

Suppose $X$ is [T₁](../properties/t1.md) and is not
[contractible](../properties/contractible.md). Let $p$ be a path
from $x$ to $y$ with $x\ne y$. There is a sequence in
$p([0,1])\setminus\{x\}$ converging to $x$ whose range is not
dense in $X$.

## Proof

The set $p^{-1}(\{x\})$ is nonempty and closed in $[0,1]$, so
it has a greatest member $a$. Since $p(1)=y\ne x$, we have $a<1$.
The continuous curve
$$
g(t)=p\left(\min\left(1,a+\frac{1}{\max(1,t)}\right)\right)
\qquad(t\in\mathbb R)
$$
avoids $x$ and tends to $x$ as $t\to+\infty$. If it tended to every
point of $X$, it would [contract the identity](common-limit-map-contraction.md).
Hence some nonempty open set $U$ fails to contain a tail of the curve.
Choose $t_n\geq n$ with $g(t_n)\notin U$. The sequence $g(t_n)$
converges to $x$ and misses $U$. $\blacksquare$
