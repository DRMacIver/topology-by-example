---
name: The realcompactification is a proper extension
status: lean
lean: TopologyByExample.RudinRealcompactification.topPoint_not_mem_range
references:
- source: rudin-1971-dowker
  locator: §IV.4, pp. 184–186
---
## Statement

The point $t(n)=\omega_n$ belongs to $Y$ and does not belong to $X$.

## Proof

For each positive integer $n$, $\operatorname{cf}(\omega_n)=\aleph_n>\aleph_0$, so $t\in Y$. Its coordinate cofinalities are not bounded by any fixed $\aleph_i$: choosing $n\geq\max(1,i)$ contradicts the required strict upper bound. Thus $t\notin X$. $\blacksquare$
