---
name: "Network weight under local countable networks"
kind: general
concerns: {properties: [locally-countable-network, countable-network, lindelof]}
status: lean
lean: TopologyByExample.Cardinals.networkWeight_le_of_locallyCountableNetwork
---
## Statement

If $X$ [locally has a countable network](../properties/locally-countable-network.md), then its network weight is at most its Lindelöf degree.
With both cardinals taken to be at least $\aleph_0$, the inequality is $nw(X)\leq L(X)$.

## Proof

Cover $X$ by the interiors of neighbourhoods with countable networks.
Choose a subcover of size at most $L(X)$ and take the union of the
corresponding networks. For $x\in U$ with $U$ open, take a chosen
neighbourhood containing $x$. A member of its network contains $x$
and lies in the trace of $U$, as required. $\blacksquare$
