---
name: "Patching $k$-networks on neighbourhoods"
kind: general
concerns: {properties: [locally-countable-k-network, countable-k-network, lindelof, regular, k1-hausdorff]}
status: lean
lean: TopologyByExample.Cardinals.kNetworkWeight_le_of_compact_regular
---
## Statement

Suppose $X$ [locally has a countable $k$-network](../properties/locally-countable-k-network.md)
and every compact subspace of $X$ is [regular](../properties/regular.md).
Then the $k$-network weight of $X$ is at most the Lindelöf degree $L(X)$,
with both cardinals taken to be at least $\aleph_0$.

## Proof

Choose a neighbourhood with a countable $k$-network at each point.
Keep at most $L(X)$ of the neighbourhoods whose interiors still cover $X$.
Take the union of their $k$-networks.

Suppose $K\subseteq U$ with $K$ compact and $U$ open. Given $x\in K$,
choose one of the selected neighbourhoods $S$ with $x\in\operatorname{int} S$.
Regularity of $K$ gives a closed neighbourhood $F$ of $x$ in $K$ inside
$U\cap\operatorname{int} S$. This set $F$ is compact and lies in the
relatively open set $U\cap S$ of $S$. Finitely many members of the
$k$-network for $S$ cover $F$ inside $U\cap S$. Finitely many such
neighbourhoods $F$ cover $K$, yielding the required finite family. $\blacksquare$
