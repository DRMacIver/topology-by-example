---
name: The point $p_r$ lies over $r$
status: lean
lean: TopologyByExample.KatetovSubspace.setOf_mem_point
order: 1
---
## Statement

For every real number $r$ and every neighbourhood $V$ of $r$ in $\mathbb{R}$, the set
$\{k \in \mathbb{N} : \varphi(k) \in V\}$ belongs to $p_r$.

## Proof

Since $s_n(r) \to r$, the set of $n$ with $s_n(r) \notin V$ is finite, so its complement
$\{n : s_n(r) \in V\}$ belongs to the free ultrafilter $v$. This complement is
$\{n : c_r(n) \in \{k : \varphi(k) \in V\}\}$, since $\varphi(c_r(n)) = s_n(r)$. So
$\{k : \varphi(k) \in V\} \in p_r$. $\blacksquare$
