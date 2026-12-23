---
name: The closed long ray with its end points identified
status: lean
lean: TopologyByExample.LongCircle.exists_isQuotientMap_closedLongRay
order: 1
---
## Statement

Let $L^* = L \cup \{\infty\}$ be the [closed long ray](../../closed-long-ray/index.md), the one-point
compactification of $L$, with least point $0$ and greatest point $\infty$. There is a quotient map
$q$ from $L^*$ onto the long circle $M^*$ such that for $x, y \in L^*$, $q(x) = q(y)$ if and only if
$x = y$ or both $x$ and $y$ lie in $\{0, \infty\}$.

## Proof

Let $q(\infty) = \infty$, $q(0) = \infty$ and $q(x) = x$ for every other $x \in L$. The condition on
the fibres holds by construction: $q$ is the identity on $L^* \setminus \{0, \infty\} = M$, and sends
$0$ and $\infty$ to $\infty \notin M$. It is onto.

*$q$ is continuous.* On the open subspace $M = L \setminus \{0\}$ of $L^*$, $q$ is the open
inclusion $M \hookrightarrow M^*$, which is continuous. At $0$, the preimage of a basic
neighbourhood $N(a, b)$ of $q(0) = \infty$ contains the open ray $\{x \in L : x < a\}$, which is
an open neighbourhood of $0$ in $L^*$. At the point $\infty$ of $L^*$: given a basic neighbourhood
$N(a, b)$ of $q(\infty) = \infty$, the set
$K = \{x \in L : x \le b\}$ is a closed interval of $L$, hence compact, and closed, so
$\{\infty\} \cup (L \setminus K)$ is a neighbourhood of $\infty$ in $L^*$. It is mapped into
$N(a, b)$, since every $x \in L$ with $x > b$ lies in $M$ and is fixed by $q$.

*$q$ is a quotient map.* The closed long ray is [compact](../../../theorems/one-point-compactification-compact.md)
and $M^*$ is [Hausdorff](../../../theorems/one-point-compactification-t2.md). A continuous map from a
compact space to a Hausdorff space is closed: a closed set is compact, its image is compact and so
closed. A closed continuous map onto a space is a quotient map: if $q^{-1}(A)$ is closed then
$A = q(q^{-1}(A))$ is closed. $\blacksquare$
