---
name: Artinian spaces are quasi-sober
kind: implication
hypotheses: [artinian]
conclusion: quasi-sober
status: lean
lean: TopologyByExample.ArtinianSpace.quasiSober
---
## Statement

Every [Artinian](../properties/artinian.md) space is [quasi-sober](../properties/quasi-sober.md).

## Proof

Let $F$ be a nonempty irreducible closed set. The descending chain condition gives
a minimal open set $U$ meeting $F$. Take $x\in F\cap U$. For every open set $V$
meeting $F$, irreducibility ensures that $U\cap V$ meets $F$. Minimality gives
$U\cap V=U$, so $x\in V$. Thus $F=\overline{\{x\}}$. $\blacksquare$
