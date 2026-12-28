---
name: Compact submaximal spaces are finite-dimensional
kind: implication
hypotheses: [compact, submaximal]
conclusion: finite-dimensional
status: lean
lean: TopologyByExample.SubmaximalSpace.finiteDimensional
---
## Statement

Every [compact](../properties/compact.md)
[submaximal](../properties/submaximal.md) space is
[finite-dimensional](../properties/finite-dimensional.md).

## Proof

Let $F$ be the [finite set of nonisolated points](submaximal-compact-nonisolated.md).
Given a finite open cover $(U_i)_{i<m}$, choose for each point $x$
an index $a(x)$ with $x\in U_{a(x)}$. Leave $U_i$ unchanged if
$i\in a(F)$, and otherwise replace it by $\{x:a(x)=i\}$. Each
replacement is open since it consists of isolated points.
Every point $x$ is still covered at index $a(x)$ and can be covered
at other indices only in $a(F)$. This gives an open shrinking of
multiplicity at most $|F|+1$. $\blacksquare$
