---
value: false
status: lean
lean: TopologyByExample.HewittTPDRudinBernstein.not_countablyMetacompactSpace
---
The inclusion $\iota : B \to X$ is continuous and injective, and it is a closed map: for any closed set $F \subseteq B$, we have $\iota^{-1}(\iota(F)) = F$ (closed in $B$), while for every $i \in I$ the preimage $c_i^{-1}(\iota(F))$ is contained in the finite set $\{a^-, a^+\}$ and is therefore closed in the Hausdorff corkscrew $T$. Thus $B$ embeds as a closed subspace of $X$.

Because Rudin's Bernstein space $B$ is [not countably metacompact](../rudin-bernstein-space/countably-metacompact.md) and [closed subspaces of countably metacompact spaces are countably metacompact](../../theorems/closed-subspace-countably-metacompact.md), $X$ is not countably metacompact. $\blacksquare$
