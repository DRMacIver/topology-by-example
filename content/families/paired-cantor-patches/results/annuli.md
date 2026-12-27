---
name: 'One clopen annulus per row'
order: 5
status: lean
lean: TopologyByExample.TwinPatches.annuli
---
## Statement

Let $a$ belong to a request target and differ from every input
code. One can choose an entry $x_{n i(n)}$ of each row and pairwise
disjoint clopen sets $V_n\ni p(x_{n i(n)})$ missing $a$.
Every neighbourhood of $a$ contains all the late $V_n$.

## Proof

Start with $m_0=0$. The target condition gives a row-$n$ code
in the cylinder $[a|m_n]$. Choose that entry. Its code differs
from $a$, so a longer prefix of length $m_{n+1}$ excludes it.
Use $V_n=[a|m_n]\setminus[a|m_{n+1}]$. The strictly increasing
prefix lengths ensure all the stated properties. $\blacksquare$
