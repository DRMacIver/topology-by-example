---
name: The proper closed sets of the three-colour graph
status: lean
lean: TopologyByExample.ThreeColourGraph.closed_form
order: 2
---
## Statement

Write $C_i$ for the set of vertices of colour $i$ together with
$\omega$ in the [three-colour graph](../index.md). Each proper
closed set is a union of some of the $C_i$ and a finite set.
In particular there are only countably many open sets.

## Proof

The complement is nonempty and open, so the closed set contains only
finitely many edges. If it contains infinitely many vertices of colour
$i$, its complement cannot contain a vertex of that colour or $\omega$.
Thus it contains all of $C_i$. Discarding the whole colours leaves only
finitely many points. There are finitely many choices of colours and
only countably many finite subsets of this countable space. $\blacksquare$
