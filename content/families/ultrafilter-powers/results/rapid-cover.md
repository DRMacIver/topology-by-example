---
name: 'Rapidity defeats Menger selection'
order: 9
when: [rapid]
status: lean
lean: TopologyByExample.Canjar.Rapid.not_menger
---
## Statement

Every rapid free ultrafilter fails the Menger property.

## Proof

For each $n$ cover $p$ by the clopen sets
$$
 U_{n,m}=\{D\in p:|D\cap[0,m]|\ge n+1\}.
$$
These sets increase with $m$ and cover $p$ because its members
are infinite. Any finite selection on each row is bounded by a
single $U_{n,m_n}$. Use [rapidity](rapid.md) to choose $D\in p$
whose increasing enumeration exceeds $m_n$ at position $n$, counting
from zero. Then $D$ belongs to none of the chosen sets. $\blacksquare$
