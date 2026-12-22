---
name: Sequentially closed sets in hereditarily Lindelöf spaces
kind: general
concerns:
  properties: [hereditarily-lindelof, sequential]
status: lean
lean: TopologyByExample.CompactRadialLayers.stable_seq
---
## Statement

Let $A$ be sequentially closed in a
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md) space $X$.
Then $A$ has the following properties.

1. $A$ is sequentially closed.
2. $A\cap C$ is compact for every compact subset $C$ of $X$.
3. Every sequence in $A$ has a subsequence all of whose cluster points in $X$ lie in $A$.

## Proof

Every sequence has a subsequence converging to all its own cluster
points. To see this, thin the sequence by transfinite recursion,
keeping an infinite set of indices almost contained in every earlier
one. At a countable limit stage, enumerate the earlier sets and choose
increasing indices from their successive finite intersections.

Whenever a cluster point fails to be a limit, pass to a subsequence
outside some neighbourhood of that point. This neighbourhood contains
no cluster point of the new sequence or any later one. Thus the open
complements of the sets of cluster points strictly increase at each
successor step. This cannot continue through $\omega_1$, since their
union is Lindelöf and a countable subcover would be bounded in the chain.

Applied to a sequence in $A$, this proves the last assertion by
sequential closedness. For a sequence in $A\cap C$ the resulting
subsequence has a cluster point in $C$ by compactness. That point
lies in $A$, so $A\cap C$ is countably compact. It is Lindelöf as
well, hence compact. $\blacksquare$
