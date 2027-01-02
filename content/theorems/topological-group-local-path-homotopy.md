---
name: 'Local homotopy of parallel paths in semilocally simply connected topological groups'
kind: implication
hypotheses: [admits-topological-group-structure, semilocally-simply-connected]
conclusion: local-path-homotopy
status: lean
lean: TopologyByExample.CWComplexes.SemilocallySimple.of_group
---
## Statement

A [semilocally simply connected](../properties/semilocally-simply-connected.md)
space that [admits a topological group structure](../properties/admits-topological-group-structure.md)
has [local homotopy of parallel paths](../properties/local-path-homotopy.md).

## Proof

Choose a neighbourhood $U$ of the identity whose loops based at
the identity contract in the group. Given $x$, choose an open
neighbourhood $V$ of $x$ with $V^{-1}V\subseteq U$, using continuity
of $(a,b)\mapsto a^{-1}b$ at $(x,x)$. Left translation by $a^{-1}$
takes any loop in $V$ based at $a$ to a loop in $U$ based at the
identity. Contract there in the ambient group and translate back.
Following one path by the reverse of another with the same endpoints
now gives a null loop, as required. $\blacksquare$
