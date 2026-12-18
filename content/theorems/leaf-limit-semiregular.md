---
name: An obstruction to semiregularity at the tip
kind: transfer
operator: leaf-limit
clauses:
  - [~arg1.t1, ~result.semiregular, arg1.has-isolated-point, arg1.discrete]
status: lean
lean: TopologyByExample.LeafLimit.discrete_of_semiregular
lean_proof: 'fun h k ↦ or_iff_not_imp_left.mpr fun hi ↦ @TopologyByExample.LeafLimit.discrete_of_semiregular X _ h k hi'
---
## Statement

If $X$ is $T_1$ and has no isolated points, semiregularity of the
[leaf limit extension](../operators/leaf-limit.md) forces $X$ to be
empty and hence discrete.

## Proof

Every open neighbourhood $V$ of the tip contains all but finitely many
leaves. Each punctured neighbourhood of an original point is infinite,
since $X$ is $T_1$ without isolated points. Thus $X\subseteq\overline V$.
Moreover $V\cup X$ is open, since punctured neighbourhoods can be
chosen to avoid the finitely many indices of the missing leaves.
Consequently $X\subseteq\operatorname{int}\overline V$.

If $X$ is nonempty, no regular open neighbourhood of the tip can
therefore lie in the open complement of $X$. $\blacksquare$
