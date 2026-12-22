---
name: 'Door spaces with a focal point have pointed contractions'
kind: implication
hypotheses: [door, has-focal-point]
conclusion: pointed-contractions
status: lean
lean: TopologyByExample.SmallSpaces.pointedContractions
---
## Statement

A [door space](../properties/door.md) with a [focal point](../properties/has-focal-point.md) has
[pointed contractions at every point](../properties/pointed-contractions.md).

## Proof

Let $p$ be a focal point of $X$: the only open set containing $p$ is $X$. Let $x \in X$. Define
$H : [0, 1] \times X \to X$ by $H(t, x) = x$ for all $t$ and, for $y \neq x$,

$$H(t, y) = \begin{cases} y & t < 1/2, \\ p & t = 1/2, \\ x & t > 1/2. \end{cases}$$

Then $H(0, y) = y$, $H(1, y) = x$ and $H(t, x) = x$ for all $y$ and $t$. We show that $H$ is continuous.

Let $U \subseteq X$ be open. If $p \in U$, then $U = X$ and $H^{-1}(U) = [0, 1] \times X$. Suppose that
$p \notin U$. If $x \notin U$, then $H^{-1}(U) = [0, 1/2) \times U$, which is open. If $x \in U$, then
$x \neq p$. The set $\{x\}$ is open or closed. If it were closed, its complement would be an open set
containing $p$ and not $x$, which is impossible. So $\{x\}$ is open, and

$$H^{-1}(U) = \bigl([0, 1/2) \times U\bigr) \cup \bigl((1/2, 1] \times X\bigr) \cup \bigl([0, 1] \times \{x\}\bigr)$$

is open. $\blacksquare$
