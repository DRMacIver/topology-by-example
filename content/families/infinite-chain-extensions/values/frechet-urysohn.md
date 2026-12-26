---
property: frechet-urysohn
value: true
when: [closed, frechet]
status: lean
lean: TopologyByExample.InfiniteChain.frechetUrysohn_iff
lean_proof: '(TopologyByExample.InfiniteChain.frechetUrysohn_iff o h_closed).mpr h_frechet'
---
The [Fréchet–Urysohn criterion](../results/frechet.md) applies
because compact residuals are closed. $\blacksquare$
