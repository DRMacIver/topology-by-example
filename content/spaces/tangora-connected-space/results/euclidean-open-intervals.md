---
name: Connected Euclidean open sets
status: lean
lean: TopologyByExample.Tangora.isPreconnected_preimage
order: 10
---
## Statement

Every connected Euclidean open set is connected in Tangora's topology.

## Proof

Let a nonempty Euclidean open set $S$ be connected, and suppose that $U,V$ separate it in Tangora's topology. Both $U$ and $V$ are open in the whole space because $S$ is open. For every $x\in U$ there is a usual open interval $I\subseteq S$ about $x$ on which all the points of one rational class, $A$ or $B$, belong to $U$. Every irrational $c\in I$ lies in the closure of $U$. Indeed, every neighbourhood of $c$ contains all the rationals in a smaller interval about $c$, which meets the chosen dense class. Hence $c\in U$, since $V$ is open and disjoint from $U$.

If a point of $I$ belonged to $V$, the same argument with the colours interchanged would give a smaller open interval in $I$ whose irrational points all lie in $V$. Such an interval contains an irrational, and every irrational in $I$ already lies in $U$. Thus $I\subseteq U$. The same reasoning applies to $V$, so $U$ and $V$ would separate $S$ in its Euclidean topology. $\blacksquare$
