---
name: Lindelöf Toronto spaces without isolated points are hereditarily Lindelöf
kind: implication
hypotheses: [toronto, ~has-isolated-point, lindelof]
conclusion: hereditarily-lindelof
status: lean
lean: TopologyByExample.TorontoSpace.hereditarilyLindelof
---
## Statement

Every [Lindelöf](../properties/lindelof.md) [Toronto space](../properties/toronto.md)
without [isolated points](../properties/has-isolated-point.md) is
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md).

## Proof

Finite spaces are hereditarily Lindelöf. In the infinite case,
each nonempty open subspace is
[homeomorphic to the whole space](toronto-interior-homeomorphic.md)
and therefore Lindelöf.

Given a subset $A\subseteq X$ and a cover by relatively open sets,
write each member as $A\cap U_i$ with $U_i$ open in $X$.
The open subspace $\bigcup_i U_i$ is Lindelöf, so countably many
$U_i$ cover it. Their traces cover $A$. $\blacksquare$
