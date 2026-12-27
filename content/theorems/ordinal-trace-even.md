---
name: 'Traces missing the odd integers'
kind: general
status: lean
lean: TopologyByExample.CompactTraces.missing_assignment
---
## Statement

Let $(B_i)_{i\in I}$ be a family of subsets of a nonempty set $X$,
with $|I|\le\aleph_1$. One can assign
[traces](../families/moore-trace-extensions/index.md) $A_i$
so that some infinite subset of $\mathbb N$ meets each $A_i$
only finitely often.

## Proof

Choose a [representation of finite membership patterns](moore-trace-representation.md).
It satisfies the trace conditions. A nonempty set has a pattern
requiring membership, and infinitely many violations of disjointness
or a finite cover would repeat an impossible pattern.
Replace each representing set $A_i$ by $\{2n:n\in A_i\}$.
The injection $n\mapsto 2n$ preserves infinitude, finite intersections
and inclusions modulo finite sets. All odd integers are left over. $\blacksquare$
