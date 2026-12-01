---
value: false
status: lean
lean: TopologyByExample.Gustin.not_biconnected
---
For a positive integer $a$, let $R_a$ consist of the word points beginning with $a$ and the points $(n,\{s,t\})$ for which both $s,t$ begin with $a$. This set is open, since every basic neighbourhood of each of its points stays in $R_a$. The [common-closure argument](results/closures-meet.md) applies inside $R_a$. Indeed, relative open sets are open in the whole space, and if the selected word points $s,t$ begin with $a$, the common point $(n,\{s,t\})$ and the two words witnessing adherence also belong to $R_a$. When the selected words agree, the common word itself suffices. Thus any two nonempty relative open sets have intersecting relative closures, so $R_a$ is connected.

The sets $R_1$ and $R_2$ are disjoint. Each $R_a$ contains the distinct words $(a,1)$ and $(a,2)$. These [disjoint nondegenerate connected sets rule out biconnectedness](../../theorems/disjoint-connected-subsets-of-biconnected.md). $\blacksquare$
