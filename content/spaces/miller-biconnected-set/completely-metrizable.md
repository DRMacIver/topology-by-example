---
value: false
status: lean
lean: TopologyByExample.MillerBiconnectedSet.not_isCompletelyMetrizableSpace
lean_proof: TopologyByExample.MillerBiconnectedSet.not_isCompletelyMetrizableSpace required_pos_ch
---
Suppose for contradiction that $M$ is completely metrizable. Because $M$ is dense in the compact metrizable space $K$, [a dense completely metrizable subspace of a metrizable space is a $G_\delta$ set](../../theorems/dense-completely-metrizable-gdelta.md), so $M$ is a $G_\delta$ subset of $K$.

The open Cantor strip $C \times (-1, 1)$ embeds as an open subset of $K$, so the preimage $G \subseteq C \times (-1, 1)$ of $M$ is a dense $G_\delta$ subset of $C \times (-1, 1)$. Write $G = \bigcap_{n \in \mathbb{N}} U_n$ with each $U_n$ dense and open in $C \times (-1, 1)$. For each basic open interval $I_k \subseteq (-1, 1)$ from a countable base of $(-1, 1)$ and each $n \in \mathbb{N}$, the projection $\pi_C(U_n \cap (C \times I_k))$ is dense and open in the compact Hausdorff space $C$. By the Baire category theorem in $C$, there exists $x \in C$ belonging to all these projections, which makes the vertical section $G_x = \{y \in (-1, 1) : (x, y) \in G\}$ a dense $G_\delta$ subset of $(-1, 1)$. Since $(-1, 1)$ is a nonempty Baire space with no isolated points, $G_x$ is uncountable.

However, the entire vertical segment $\{x\} \times [-1, 1]$ is a path-connected proper subcontinuum of $K$, hence lies in a single composant of $K$. Since $M$ meets every composant of $K$ in a countable set (as established in [biconnectedness](biconnected.md)), the section $G_x$ must be countable, a contradiction. $\blacksquare$
