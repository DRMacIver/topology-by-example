---
name: The specialisation order
order: 1
status: lean
lean: TopologyByExample.InfiniteChain.specialisation
references:
  - {source: xu-xu-ji-qiu-2026-kernel-retracts, locator: 'Proposition 5.1'}
---
## Statement

Write $x\leq y$ when every open neighbourhood of $x$ contains $y$.
In $E$ the strict comparisons are $o<p_n$ for all $n$ and $p_m<p_n$
for $m<n$.

## Proof

Every open neighbourhood of $o$ contains the chain, and each open
neighbourhood of $p_m$ contains $T_m$. Conversely
$$
P_m=(Z\setminus\{o\})\cup T_m
$$
is open and misses all earlier chain points and $o$. The trace
$Z\setminus\{o\}$ is itself open in $E$. For each $x\in Z$ the
complement of $\{x\}$ in $E$ is open, since its residual is finite.
These sets rule out all other strict comparisons. $\blacksquare$
