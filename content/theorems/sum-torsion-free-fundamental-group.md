---
name: A disjoint sum has a torsion-free fundamental group iff both summands do
kind: transfer
lean_universe: shared
operator: sum
rule: iff-all
property: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.sum_torsionFreeFundamentalGroup_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ has a
[torsion-free fundamental group](../properties/torsion-free-fundamental-group.md) if and only if both $X$ and $Y$ do.

## Proof

Every loop in $X \sqcup Y$ lies in the summand containing its basepoint,
since the interval is connected and the summands are clopen. The same
holds for a based homotopy of loops, since the square is connected.
Thus inclusion of either summand induces an isomorphism on fundamental
groups at every point of that summand. The groups are torsion-free at all
basepoints exactly when this holds in each summand. $\blacksquare$
