---
value: true
status: lean
lean: TopologyByExample.KModifiedHewittBernsteinTPD.countablyMetacompactSpace
---
Let $O = X \setminus \{p_0\}$. Because $(X, \tau_K)$ is [Urysohn](urysohn.md), it is Hausdorff, so $O$ is open in $(X, \tau_K)$. As shown in the proof of [local connectedness](locally-connected.md), the set $A$ is closed in $(O, \tau_0)$, so $(O, \tau_K)$ is homeomorphic to $(O, \tau_0)$.

In $(X, \tau_0)$, write $\beta_n : \bigsqcup_{i \in \mathbb{R}} L \to (X, \tau_0)$ for the $n$-th band closed embedding as in [Hewitt's condensed Bernstein TPD corkscrew](../hewitt-bernstein-tpd/countably-metacompact.md). The open subspace $(O, \tau_0)$ is covered by the following countably many closed subspaces:
1. for each $n \in \mathbb{Z} \setminus \{0\}$, the full band $\beta_n(\bigsqcup_{i \in \mathbb{R}} L)$, homeomorphic to $\bigsqcup_{i \in \mathbb{R}} L$;
2. the non-zero copies in band $0$, namely $\beta_0(\bigsqcup_{i \ne 0} L)$, homeomorphic to $\bigsqcup_{i \ne 0} L$;
3. for each $k \in \mathbb{N}$, the image under $\varphi$ of the closed subset $\{y \in L : d_\infty(y, b_0) \ge 1/(k + 1)\}$ of $L$.

Because $L$ is countably metacompact, every closed subspace of $L$ is [countably metacompact](../../theorems/closed-subspace-countably-metacompact.md), and every disjoint sum of copies of $L$ is [countably metacompact](../../theorems/disjoint-sum-countably-metacompact.md). Since these countably many closed subspaces cover $O$, $(O, \tau_0)$ is countably metacompact by the [countable closed cover theorem for countable metacompactness](../../theorems/countably-metacompact-countable-closed-cover.md).

Because $O$ is an open countably metacompact subspace of $(X, \tau_K)$ with countably compact complement $\{p_0\}$, the space $(X, \tau_K)$ is countably metacompact by the theorem that [an open countably metacompact subspace with countably compact complement makes the space countably metacompact](../../theorems/open-countably-metacompact-countably-compact-complement.md). $\blacksquare$
