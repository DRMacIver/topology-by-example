---
name: Intersections with open convex sets are connected
status: lean
lean: TopologyByExample.BernsteinPlane.isPreconnected_inter_open_convex
---
## Statement

For every open convex subset $O$ of $\mathbb{R}^2$, the set $A \cap O$ is connected.

## Proof

If $O$ is empty, then $A \cap O = \emptyset$, which is vacuously connected. Otherwise suppose for contradiction that $A \cap O$ is the union of two disjoint nonempty sets $(A \cap O) \cap U$ and $(A \cap O) \cap V$, where $U, V \subseteq \mathbb{R}^2$ are open. Put $U' = U \cap O$ and $V' = V \cap O$; these are open subsets of $O$ meeting $A$, with $A \cap U' \cap V' = \emptyset$. Because $A$ is [dense in $\mathbb{R}^2$](density.md), the open set $U' \cap V'$ is empty.

Choose $x \in A \cap U'$ and $y \in A \cap V'$. Because $O$ is convex, the closed line segment from $x$ to $y$ lies in $O$. By compactness of this segment and openness of $O$, $U'$ and $V'$, a sufficiently thin closed rectangle $R$ with end edges centred at $x$ and $y$ lies entirely in $O$, with its two short end edges contained in $U'$ and $V'$ respectively.

Applying the rectangle argument from the proof of [a continuum outside two disjoint plane opens](../../../theorems/plane-open-separation-continuum.md) to $R$ and the disjoint open sets $U'$ and $V'$ produces a nondegenerate compact connected subset $K \subseteq R \setminus (U' \cup V') \subseteq O \setminus (U \cup V)$. Being compact in $\mathbb{R}^2$, $K$ is closed in $\mathbb{R}^2$ and therefore [meets $A$](meets-continua.md) at a point of $A \cap O$ outside $U \cup V$, contradicting $A \cap O \subseteq U \cup V$. Hence $A \cap O$ is connected. $\blacksquare$
