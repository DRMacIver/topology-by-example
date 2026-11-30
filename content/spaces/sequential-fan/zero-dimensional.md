---
value: true
status: lean
lean: TopologyByExample.SequentialFan.instZeroDimensionalSpace
---
We show that the open and closed sets form a base. Let $U$ be open and $x \in U$.
If $x = v$, then $U$ is closed, since it contains $v$, so $U$ itself is an open and
closed set containing $x$ inside $U$. If $x \ne v$, then $\{x\}$ is open, and it is
closed since its complement contains $v$ and misses at most one point of each
spine. So $\{x\}$ is an open and closed set with $x \in \{x\} \subseteq U$.
$\blacksquare$
