---
name: 'A lower bound on character'
order: 20
status: lean
lean: TopologyByExample.RankedTrace.character_lower
when: [continuous, noncompact]
---
## Statement

The character of $L(r)$ is at least $\mathfrak c$.

## Proof

Choose $F,t$ as in the [missing limit lemma](defect.md).
For each $d>0$ use the motion $g_d(u)=t+d(u-t)$.
The complement of $j_{g_d}[F]$ is a neighbourhood of $t$
in the extension. Every basic patch at $t$ inside this complement
[must use $g_d$](detection.md) among its finitely many motions.
Refining each member of a local base to a single patch therefore
produces lists containing all $\mathfrak c$ distinct motions. $\blacksquare$
