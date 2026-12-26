---
name: Ultraconnectedness of the compact-set summand
order: 14
status: lean
lean: TopologyByExample.MarkedScottSum.ultraconnected_compact
---
## Statement

$Q_A$ is ultraconnected.

## Proof

If $K,L\in Q_A$, then $K\cup L\in Q_A$. Each basic open neighbourhood
of $K\cup L$ contains both $K$ and $L$, so the union belongs to both
singleton closures. Hence any two nonempty closed sets meet. $\blacksquare$
