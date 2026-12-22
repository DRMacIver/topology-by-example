---
name: 'Artinian spaces are quasi-sober'
kind: implication
hypotheses: [artinian]
conclusion: quasi-sober
status: lean
lean: TopologyByExample.ArtinianSpace.quasiSober
cross_ids:
  pi-base: [T000866]
---
## Statement

Every [Artinian](../properties/artinian.md) space is [quasi-sober](../properties/quasi-sober.md).

## Proof

For a nonempty irreducible closed set $F$, take a minimal open set $U$
meeting $F$. If another open set $V$ meets $F$, then $U\cap V$ meets $F$
by irreducibility, so $U\subseteq V$ by minimality. Thus any point of
$U\cap F$ lies in every open set meeting $F$ and has closure $F$. $\blacksquare$
