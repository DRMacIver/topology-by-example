---
name: 'Totally countably compact spaces are weakly compact-bounded'
kind: implication
hypotheses: [totally-countably-compact]
conclusion: weakly-compact-bounded
status: lean
lean: TopologyByExample.WeaklyCompactBoundedSpace.of_totallyCountablyCompact
---
## Statement

Every [totally countably compact](../properties/totally-countably-compact.md)
space is [weakly compact-bounded](../properties/weakly-compact-bounded.md).

## Proof

Given nonempty open sets $U_n$, choose $x_n\in U_n$. Some compact set
contains $x_n$ for infinitely many $n$, hence meets all corresponding $U_n$. $\blacksquare$
