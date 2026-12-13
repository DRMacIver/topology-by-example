---
name: Hereditarily Lindelöf KC spaces are strongly KC
kind: implication
hypotheses: [kc-space, hereditarily-lindelof]
conclusion: strongly-kc
status: lean
lean: TopologyByExample.stronglyKC_of_kc_hereditarilyLindelof
---
## Statement

Every [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
[KC](../properties/kc-space.md) space is [strongly KC](../properties/strongly-kc.md).

## Proof

Each countably compact subspace is Lindelöf, hence
[compact](lindelof-countably-compact-implies-compact.md), and therefore closed. $\blacksquare$
