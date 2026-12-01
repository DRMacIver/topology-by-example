---
name: Countably compact and fully T₄ implies compact
kind: implication
hypotheses: [countably-compact, fully-t4]
conclusion: compact
status: lean
lean: TopologyByExample.compactSpace_of_countablyCompactSpace_of_fullyT4Space
---
## Statement

Every [countably compact](../properties/countably-compact.md)
[fully T₄](../properties/fully-t4.md) space is [compact](../properties/compact.md).

## Proof

Suppose an open cover has no finite subcover, and take an open point-star
refinement. For each point $x$, choose an original cover member $U(x)$ containing
its point-star. Recursively choose $x_n$ outside $U(x_0),\ldots,U(x_{n-1})$.

No refinement member contains two terms $x_m,x_n$ with $m<n$: a member containing
$x_m$ lies in $U(x_m)$, which excludes $x_n$. But countable compactness gives a
cluster point of this sequence. A refinement member containing that cluster
point is a neighbourhood meeting infinitely many terms, a contradiction.
$\blacksquare$
