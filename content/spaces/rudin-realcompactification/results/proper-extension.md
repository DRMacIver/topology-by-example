---
name: The realcompactification is a proper extension
status: lean
lean: TopologyByExample.RudinRealcompactification.topPoint_not_mem_range
references:
- source: rudin-1971-dowker
  locator: §IV.4, pp. 184–186
---
## Statement

The point $t$ defined by $t(n) = \omega_n$ for all $n \ge 1$ belongs to $Y$ and does not belong to $X$.

## Proof

For each positive integer $n$, $\operatorname{cf}(\omega_n) = \aleph_n > \aleph_0$, so $t \in Y$. Its coordinate cofinalities are not strictly bounded by any finite aleph $\aleph_i$: taking $n = \max(1, i)$ gives $\operatorname{cf}(t(n)) = \aleph_n \ge \aleph_i$. Thus $t \notin X$. $\blacksquare$
