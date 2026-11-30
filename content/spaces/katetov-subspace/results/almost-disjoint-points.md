---
name: The set $E_r$ belongs to $p_t$ only for $t = r$
status: lean
lean: TopologyByExample.KatetovSubspace.range_code_mem_point_iff
order: 3
---
## Statement

Let $r$ be a real number and $t$ an irrational number. Then $E_r \in p_t$ if and only if
$r = t$.

## Proof

*If $r = t$*, then $E_t \in p_t$, since $\{n : c_t(n) \in E_t\} = \mathbb{N}$.

*If $r \ne t$*, choose disjoint open sets $V \ni r$ and $W \ni t$ in $\mathbb{R}$. Since
$s_n(r) \to r$, only finitely many $n$ have $s_n(r) \notin V$, so only finitely many have
$s_n(r) \in W$. So $E_r \cap \{k : \varphi(k) \in W\}$, which lies in
$\{c_r(n) : s_n(r) \in W\}$, is finite. The set $\{k : \varphi(k) \in W\}$
[belongs to $p_t$](points-over-reals.md), and $p_t$
[contains no finite set](free-points.md), so $E_r \notin p_t$. $\blacksquare$
