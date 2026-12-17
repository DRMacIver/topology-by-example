---
name: Injectively path connected weak Hausdorff Rothberger spaces have at most one point
kind: implication
hypotheses: [injectively-path-connected, rothberger, weak-hausdorff]
conclusion: subsingleton
status: lean
lean: TopologyByExample.SatI.subsingleton_of_rothberger
---
## Statement

Every [injectively path connected](../properties/injectively-path-connected.md) [weak Hausdorff](../properties/weak-hausdorff.md)
[Rothberger](../properties/rothberger.md) space has at most one point.

## Proof

Suppose $x \neq y$ are points of such a space $X$, and let $\gamma : [0,1] \to X$ be an injective path
from $x$ to $y$. Since $X$ is weak Hausdorff, the image of every closed subset of the compact Hausdorff
space $[0,1]$ is closed in $X$, so $\gamma$ is a closed map. Hence $\gamma$ is a closed embedding and
$A = \gamma([0,1])$ is a closed subspace of $X$ homeomorphic to $[0,1]$.

Define $f : X \to \mathbb{R}$ by $f(\gamma(t)) = 5t$ on $A$ and $f = 0$ off $A$. For $n \in \mathbb{N}$ and
$a \in [0,5]$ let $U_n(a) = (X \setminus A) \cup f^{-1}(a - 2^{-n}, a + 2^{-n})$. The complement of
$U_n(a)$ is $\gamma(\{t : 5t \notin (a-2^{-n}, a+2^{-n})\})$, the image of a closed set under the closed map
$\gamma$, so each $U_n(a)$ is open, and for fixed $n$ the sets $U_n(a)$ cover $X$. Since $X$ is Rothberger,
choose one $U_n(a_n)$ from each cover $\{U_n(a) : a\}$ so that the chosen sets cover $X$. Then they cover
$A$, and a point $\gamma(t)$ with $5t \in [0,5]$ lies in $U_n(a_n)$ only if $5t \in (a_n - 2^{-n}, a_n + 2^{-n})$.
So the intervals $(a_n - 2^{-n}, a_n + 2^{-n})$ cover $[0,5]$. Their total length is
$\sum_n 2 \cdot 2^{-n} = 4 < 5$, which is impossible. $\blacksquare$
