---
value: false
status: lean
lean: TopologyByExample.BridgeProfiles.DeletedPlank.not_baireSpace
---
## Proof

For each $d \in \mathbb{N}$, let $F_d$ be the set of points of tree depth at most $d$. Each $F_d$ is closed, because its preimage in the base space is all of the base and its preimage in any bridge copy either is the whole copy or is contained in the closed port set. Moreover, every nonempty open set $U$ containing a node $w$ meets the spine of the bridge attached at $w$ in a member of the free ultrafilter, hence contains a child of $w$ of strictly greater depth. Iterating this step climbs past any bound $d$, so $F_d$ has empty interior. Since the space is the countable union $\bigcup_{d \in \mathbb{N}} F_d$ of closed nowhere-dense sets, it is not a Baire space. $\blacksquare$
