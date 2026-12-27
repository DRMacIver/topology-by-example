---
name: 'Every almost P-space is Volterra'
kind: implication
hypotheses: [almost-p-space]
conclusion: volterra
status: lean
lean: TopologyByExample.AlmostPSpace.volterra
---
## Statement

Every [almost P-space](../properties/almost-p-space.md) is
[Volterra](../properties/volterra.md).

## Proof

Let $A$ and $B$ be dense $G_\delta$ sets. For each nonempty open set $U$,
the set $U\cap A$ is a nonempty $G_\delta$ set. Its interior is nonempty
and therefore meets $B$. Thus $U$ meets $A\cap B$. $\blacksquare$
