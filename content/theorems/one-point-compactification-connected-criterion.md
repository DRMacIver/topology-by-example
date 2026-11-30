---
name: A one-point compactification is connected iff the space has no nonempty compact clopen subset
kind: general
status: lean
lean: TopologyByExample.preconnectedSpace_onePoint_iff
concerns:
  properties: [connected]
  operators: [one-point-compactification]
---
## Statement

Let $X$ be a space. Its [one-point compactification](../operators/one-point-compactification.md)
$X^*$ is [connected](../properties/connected.md) if and only if the only subset of $X$ that is
compact, open and closed is the empty set.

## Proof

Recall that the open sets of $X^*$ are the open sets of $X$ and the sets
$\{\infty\} \cup (X \setminus K)$ with $K$ a closed compact subset of $X$; so the closed
subsets of $X^*$ that do not contain $\infty$ are exactly the closed compact subsets of $X$.
The space $X^*$ is nonempty, so it is connected exactly when its only subsets that are both
open and closed are $\emptyset$ and $X^*$.

Suppose that $X^*$ is connected and that $K \subseteq X$ is compact, open and closed. Then
$K$ is open in $X^*$, and it is closed in $X^*$, being a closed compact subset of $X$. It
does not contain $\infty$, so it is not $X^*$, and therefore $K = \emptyset$.

Conversely, suppose that $X$ has no nonempty compact clopen subset, and let $T$ be a subset
of $X^*$ that is both open and closed. One of $T$ and $X^* \setminus T$ does not contain
$\infty$; call it $S$. Then $S$ is open and closed in $X^*$ and lies in $X$, so it is open in
$X$, and, as a closed subset of $X^*$ missing $\infty$, it is a closed compact subset of $X$.
Hence $S = \emptyset$, and $T$ is $\emptyset$ or $X^*$. $\blacksquare$

For example, the one-point compactification of an infinite discrete space is not connected,
since its finite subsets are compact, open and closed, while that of the rationals is
connected, since every compact subset of the rationals has empty interior.
