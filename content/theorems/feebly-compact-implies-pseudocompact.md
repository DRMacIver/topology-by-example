---
name: Feebly compact spaces are pseudocompact
kind: implication
hypotheses: [feebly-compact]
conclusion: pseudocompact
status: lean
lean: TopologyByExample.FeeblyCompactSpace.pseudocompact
---
## Statement

Every [feebly compact](../properties/feebly-compact.md) space is
[pseudocompact](../properties/pseudocompact.md).

## Proof

Suppose $f:X\to\mathbb R$ is continuous and unbounded.
Each $U_n=\{x:|f(x)|>n\}$ is nonempty and open.
Choose a point $x$ each of whose neighbourhoods meets infinitely many $U_n$.
For an integer $m>|f(x)|$ the neighbourhood $\{y:|f(y)|<m\}$ of $x$ misses
every $U_n$ with $n\ge m$, a contradiction. $\blacksquare$
