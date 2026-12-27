---
name: 'Lindelöf spaces from proper maps'
kind: general
concerns: {properties: [countable-network, lindelof]}
status: lean
lean: TopologyByExample.SigmaStability.Presented.lindelof
---
## Statement

Suppose $X$ is a continuous image of a space $F$ admitting a
proper map $p:F\to M$ to a space with a countable network.
Here proper means closed and continuous with compact fibres.
Then $X$ is Lindelöf.

## Proof

A space with a countable network is Lindelöf. Indeed, given an
open cover, for each network member contained in some member of
the cover choose one such cover member.

Given an open cover of $F$, cover each fibre $p^{-1}(m)$ by a
finite subfamily with union $U_m$. The open set
$V_m=M\setminus p[F\setminus U_m]$ contains $m$, and its
preimage lies in $U_m$. Countably many $V_m$ cover $M$.
Their finite subfamilies together cover $F$, so $F$ is Lindelöf.
Pass to the continuous image $X$. $\blacksquare$
