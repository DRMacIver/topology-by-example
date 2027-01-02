---
name: 'Countable compactness from limit point compactness and compact point closures in $T_0$ spaces'
kind: implication
hypotheses: [compact-point-closures, t0, limit-point-compact]
conclusion: countably-compact
status: lean
lean: TopologyByExample.CompactPointClosures.countablyCompact
---
## Statement

Every [limit point compact](../properties/limit-point-compact.md)
[$T_0$](../properties/t0.md) space with
[compact point closures](../properties/compact-point-closures.md)
is [countably compact](../properties/countably-compact.md).

## Proof

Suppose an increasing sequence of proper open sets $U_n$ covers $X$.
For each $n$ take a point outside $U_n$ and a
[closed specialisation](compact-point-closures-closed-specialisations.md)
$p_n$ of that point. Then $p_n\notin U_n$. The set of all $p_n$ is
infinite, since any finite set lies in some $U_n$. Yet each $U_n$
meets that set in only finitely many points. Given any $x\in U_n$,
delete those finitely many closed points other than $x$ from $U_n$.
The resulting neighbourhood shows that $x$ is not an accumulation
point. This contradicts limit point compactness.
Taking successive finite unions of any countable open cover proves
the result. $\blacksquare$
