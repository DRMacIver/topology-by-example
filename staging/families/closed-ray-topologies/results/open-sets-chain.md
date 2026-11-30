---
name: The open sets form a chain
status: lean
lean: Topology.IsUpperSet.isChain_isOpen
order: 2
---
## Statement

Let $X$ be a linearly ordered set with its closed-ray topology. For any two open sets $U$ and
$V$, either $U \subseteq V$ or $V \subseteq U$.

## Proof

The open sets are the upper sets. Suppose $U \not\subseteq V$ and $V \not\subseteq U$, and choose
$u \in U \setminus V$ and $v \in V \setminus U$. If $u \le v$, then $v \in U$, as $U$ is an upper
set, a contradiction; if $v \le u$, then $u \in V$, as $V$ is an upper set, again a contradiction.
$\blacksquare$
