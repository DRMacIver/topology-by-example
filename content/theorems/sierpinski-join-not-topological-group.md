---
name: A Sierpiński join of nonempty spaces admits no topological group structure
kind: transfer
operator: sierpinski-join
conditions:
- arg1.nonempty
- arg2.nonempty
clauses:
- - ~result.admits-topological-group-structure
status: lean
lean: TopologyByExample.HomeoGroups.sierpinskiJoin_not_admitsTopologicalGroupStructure
---
## Statement

If $X$ and $Y$ are nonempty, then $X \triangleleft Y$ [admits no topological group structure](../properties/admits-topological-group-structure.md).

## Proof

If $X \triangleleft Y$ carried a compatible group multiplication, choosing $x \in X$ and $y \in Y$ would yield an autohomeomorphism $z \mapsto x z^{-1} y$ interchanging $y$ and $x$, contradicting that $y$ [specialises](../operators/sierpinski-join.md) to $x$ while $x$ does not specialise to $y$. $\blacksquare$
