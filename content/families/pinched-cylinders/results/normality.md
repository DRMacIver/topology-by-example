---
name: The criterion for normality
order: 6
status: lean
lean: TopologyByExample.PinchedCylinder.normalSpace_iff
---
## Statement

The pinched cylinder is normal if and only if $X$ is normal and countably paracompact.

## Proof

*If $X$ is normal and countably paracompact.* Then [its product with the real line is normal](../../../theorems/normal-countably-paracompact-real-product.md). Let $A,B$ be disjoint closed subsets of $P(d)$. Choose disjoint open neighbourhoods $U,V$ of their preimages. The sets of points whose entire fibres lie in $U$ and in $V$ are disjoint open neighbourhoods of $A,B$. Indeed, they are the complements of the images of the closed sets $U^c,V^c$, and every fibre is nonempty.

*If $P(d)$ is normal.* The [level of height $-1$](levels.md) is a closed copy of $X$, so $X$ is normal. The restriction of $q$ to $X\times(-\infty,-1]$ is a closed embedding, since it is continuous and injective and $q$ is [closed](closed-projection.md). This product is therefore normal. The second factor contains a sequence of points less than $-1$ converging to $-1$. Hence [normality of the product forces countable paracompactness of $X$](../../../theorems/normal-product-convergent-sequence.md). $\blacksquare$
