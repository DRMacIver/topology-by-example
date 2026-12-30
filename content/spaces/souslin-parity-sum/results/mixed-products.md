---
name: Hereditary Lindelöfness of the mixed products
status: lean
lean: TopologyByExample.ProjectiveParity.Family.mixed
order: 20
---
## Statement

If $i\ne j$, then $X_i\times X_j$ is [hereditarily Lindelöf](../../../properties/hereditarily-lindelof.md).

## Proof

Let $\mathcal U$ be a family of open sets covering an arbitrary
subset $A$ of the product. The cone above a node consists of the
node and all its extensions. Let $R$ consist of the pairs of names
$(u,v)$ for which the product of the cones above $p_i(u),p_j(v)$
is contained in one member of $\mathcal U$.

Choose $\alpha$ by the [two extension tests](../../../theorems/free-tree-joint-reflection.md).
For each pair in $R$ below $\alpha$ on both sides choose a
witnessing member of $\mathcal U$. This gives countably many
sets. We claim they cover the pairs in $A$ with both heights
at least $\alpha$.

For such a pair $(x,y)$ take names $u,v$ representing $x,y$.
Choose an open rectangle about $(x,y)$ in one member of the
cover. Apply [simultaneous refinement](simultaneous.md)
to $u$ with the other neighbourhood unrestricted, and then
to $v$ with the first neighbourhood unrestricted. This gives
extensions of $u,v$ whose pair belongs to $R$. For each common
predecessor of $u,v$, apply the same refinement with both
neighbourhoods prescribed. The resulting node $w$ has
$(w,w)\in R$. Reflection now gives the required low pair of
predecessors and verifies the claim.

The remaining points lie in countably many rows and columns
because each level is countable. Each row or column is
[hereditarily Lindelöf](../../../theorems/souslin-colours-hereditarily-lindelof.md).
Choose countably many more members on each. $\blacksquare$
