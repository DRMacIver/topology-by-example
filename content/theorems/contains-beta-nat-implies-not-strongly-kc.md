---
name: Strongly KC spaces omit $\beta\mathbb N$
kind: implication
hypotheses: [contains-beta-nat]
conclusion: ~strongly-kc
status: lean
lean: TopologyByExample.ContainsBetaNat.not_stronglyKC
---
## Statement

A space [containing a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md) is not [strongly KC](../properties/strongly-kc.md).

## Proof

The copy contains [Novák's space](../spaces/novak-space/index.md),
which is countably compact and noncompact. If closed in the whole space
it would be closed in the compact copy, hence compact. $\blacksquare$
