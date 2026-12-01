---
name: Open covers have disjoint open refinements
status: lean
lean: TopologyByExample.RudinRealcompactification.exists_open_partition_refinement
references:
- source: rudin-1971-dowker
  locator: §IV.4, pp. 184–186
---
## Statement

Every open cover of $Y$ has a subordinate partition into open sets.

## Proof

Fix an open cover $\mathcal C$. Call an open set *good* if it lies in a member of $\mathcal C$. For each nonempty open set $U$, put $t_U(n)=\sup\{x(n):x\in U\}$. These ordinal ranks are monotone under inclusion. Each $t_U(n)$ is a nonzero limit ordinal.

We first partition $U$ into open pieces so that every piece which is not good has smaller rank in at least one coordinate. If some $t_U(n)$ has countable cofinality, choose a countable cofinal sequence below it and assign each point to the first upper cut containing its $n$th coordinate. These disjoint clopen strips cover $U$: no point can have its $n$th coordinate equal to the countable-cofinality endpoint. Each strip has strictly smaller $n$th rank.

Otherwise all $t_U(n)$ have uncountable cofinality, so $t_U\in Y$. Choose a cover member containing $t_U$ and a box $(a,t_U]$ inside that member. Partition $U$ according to the truth values of $x(n)\leq a(n)$ for all $n$. These pieces are open, since the coordinate cuts are clopen and $Y$ is a P-space. The piece on which all inequalities fail lies in $(a,t_U]$ and is good. Every other piece has its rank in some coordinate at most $a(n)<t_U(n)$.

Starting with $Y$, refine its open partition by this procedure, and take common refinements at each countable limit stage. The P-space property keeps all cells open. For a fixed point, the rank in each coordinate is nonincreasing along the countable ordinal stages. Each coordinate attains its least rank; the countably many first attainment stages are bounded by a countable ordinal. Beyond that bound no coordinate rank can decrease, so the point's next cell is good.

For each point choose its first good cell. Two chosen cells that meet are nested, since they come from successive partitions. If their first-good stages differed, the point choosing the later cell already lay in the earlier good cell, a contradiction. Thus intersecting chosen cells coincide. They form the required open partition. $\blacksquare$
