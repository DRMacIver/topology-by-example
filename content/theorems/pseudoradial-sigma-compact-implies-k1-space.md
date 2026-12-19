---
name: Compact coherence of σ-compact pseudoradial spaces
kind: implication
hypotheses: [pseudoradial, sigma-compact]
conclusion: k1-space
status: lean
lean: TopologyByExample.RadialMore.Pseudo.coherent_of_sigmaCompact
---
## Statement

Every [pseudoradial](../properties/pseudoradial.md)
[σ-compact](../properties/sigma-compact.md) space is
[compactly coherent](../properties/k1-space.md).

## Proof

Suppose $A\subseteq X$ meets each compact subset in a relatively closed
set. Let $(y_i)$ be a transfinite sequence in $A$ converging to a point
$x\notin A$. For each compact $K$, relative closedness in $K\cup\{x\}$
gives a neighbourhood of $x$ disjoint from $A\cap K$. Thus the sequence
eventually misses each compact set.

Write $X=\bigcup_n K_n$ with $K_n$ compact and increasing, taking
successive finite unions of a countable compact cover. Choose $i_n$
so that $y_j\notin K_n$ for every $j\ge i_n$. For each given $j$,
the point $y_j$ belongs to all sufficiently late $K_n$, so $i_n>j$
eventually. Consequently $y_{i_n}\to x$. These countably many terms
together with $x$ form a compact set, contradicting eventual avoidance
of that set by the original sequence. Hence $A$ is radially closed,
and pseudoradiality makes it closed. $\blacksquare$
