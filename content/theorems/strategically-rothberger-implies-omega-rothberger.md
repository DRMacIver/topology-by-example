---
name: Strategically Rothberger spaces are ω-Rothberger
kind: implication
hypotheses: [strategically-rothberger]
conclusion: omega-rothberger
status: lean
lean: TopologyByExample.CoverGames.omegaRothberger_of_strategic
cross_ids:
  pi-base: [T000355]
---
## Statement

Every [strategically Rothberger](../properties/strategically-rothberger.md)
space is [$\omega$-Rothberger](../properties/omega-rothberger.md).

## Proof

Use the [tuple construction](strategically-menger-implies-omega-menger.md)
with the winning Rothberger strategy. The procedure for the empty tuple
selects one member. If each simulation for $n$ selects one member, the
Rothberger strategy chooses just one neighbourhood and we play the one
member selected by its simulation. Thus every turn selects exactly one
member. The same schedule covers all finite tuples, still without using
future covers. $\blacksquare$
