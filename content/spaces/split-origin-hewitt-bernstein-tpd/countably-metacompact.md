---
value: true
status: lean
lean: TopologyByExample.SplitOriginHewittBernsteinTPD.countablyMetacompactSpace
---
The punctured space $H' = H \setminus \{p_0\}$ embeds as an open subspace of $Y$ with complement $\{p^+, p^-\}$.

In $H$, write $\beta_n : \bigsqcup_{i \in \mathbb{R}} L \to H$ for the $n$-th band closed embedding as in [Hewitt's condensed Bernstein TPD corkscrew](../hewitt-bernstein-tpd/countably-metacompact.md). The open subspace $H'$ is covered by the following countably many closed subspaces:
1. for each $n \in \mathbb{Z} \setminus \{0\}$, the full band $\beta_n(\bigsqcup_{i \in \mathbb{R}} L)$, homeomorphic to $\bigsqcup_{i \in \mathbb{R}} L$;
2. the non-zero copies in band $0$, namely $\beta_0(\bigsqcup_{i \ne 0} L)$, homeomorphic to $\bigsqcup_{i \ne 0} L$;
3. for each $k \in \mathbb{N}$, the image under $\varphi$ of the closed subset $\{y \in L : d_\infty(y, b_0) \ge 1/(k + 1)\}$ of $L$.

Because $L$ is countably metacompact, every closed subspace of $L$ is [countably metacompact](../../theorems/closed-subspace-countably-metacompact.md), and every disjoint sum of copies of $L$ is [countably metacompact](../../theorems/disjoint-sum-countably-metacompact.md). Since these countably many closed subspaces cover $H'$, $H'$ is countably metacompact by the [countable closed cover theorem for countable metacompactness](../../theorems/countably-metacompact-countable-closed-cover.md).

Because $H'$ is an open countably metacompact subspace of $Y$ with finite (hence countably compact) complement $\{p^+, p^-\}$, $Y$ is countably metacompact by the theorem that [an open countably metacompact subspace with countably compact complement makes the space countably metacompact](../../theorems/open-countably-metacompact-countably-compact-complement.md). $\blacksquare$
