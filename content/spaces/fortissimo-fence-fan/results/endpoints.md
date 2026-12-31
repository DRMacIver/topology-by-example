---
name: The endpoints form a closed Fortissimo subspace
status: lean
lean: TopologyByExample.FortissimoFence.emb
order: 1
---
## Statement

The map from the [Fortissimo space](../../fortissimo-uncountable/index.md) on $\mathbb R\cup\{p\}$ that sends each label to the endpoint of its arm is a closed embedding.

## Proof

The map is injective, and it is continuous since an open set containing the endpoint of the arm $p$ contains the endpoints of all but countably many arms. Let $F$ be a closed set of labels. The complement of its image contains every vertex and edge. If it contains the endpoint of the arm $p$, then $p\notin F$, so $F$ is countable. Hence the complement satisfies the conditions for an [open set](../../../theorems/fortissimo-fence.md), and the image is closed. $\blacksquare$
