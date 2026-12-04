---
value: false
status: lean
lean: TopologyByExample.HewittCondensedRudinArc.not_countablyMetacompactSpace
---
We show that $\iota : B \to X$ is a closed embedding. It is continuous and injective by definition. For any closed subset $F \subseteq B$, we have $\iota^{-1}(\iota(F)) = F$, which is closed in $B$; for every $i \in \Lambda$, the preimage $c_i^{-1}(\iota(F))$ is contained in $\{a^-, a^+\}$ (as ordinary points map into $\Lambda \times \mathbb{Z} \times N$), a finite subset of the [Hausdorff Bernstein–Niemytzki corkscrew](../bernstein-niemytzki-corkscrew/t2.md), and is therefore closed in $T$. Hence $\iota(F)$ is closed in $X$, so $\iota$ is a closed map and therefore a closed embedding.

If $X$ were countably metacompact, its closed subspace $\iota(B) \cong B$ would also be countably metacompact since [closed subspaces of countably metacompact spaces are countably metacompact](../../theorems/closed-subspace-countably-metacompact.md). This contradicts the fact that the complete arc space over Rudin’s Dowker space is [not countably metacompact](../rudin-arc-space/countably-metacompact.md). $\blacksquare$
