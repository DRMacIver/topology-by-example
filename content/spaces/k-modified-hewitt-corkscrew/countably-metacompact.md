---
value: true
status: lean
lean: TopologyByExample.KModifiedHewittCorkscrew.countablyMetacompactSpace
---
Because $(X, \tau_K)$ is [Urysohn](urysohn.md) and hence T₁, the subset $O = X \setminus \{p_0\}$ is open in $(X, \tau_K)$, and its complement $\{p_0\}$ is finite and therefore countably compact. As established in the proof of [local path connectedness](locally-path-connected.md), the subspace topology of $\tau_K$ on $O$ coincides with the subspace topology of $\tau_0$.

We show that $(O, \tau_0)$ is countably metacompact by covering it with countably many closed countably metacompact subspaces:
- For each integer $n \ne 0$, the $n$-th band $B_n = \{c_i(q_n(y)) : i \in \mathbb{R}, y \in N\}$ misses $p_0$ (since $p_0$ lies in the open upper half-plane of level $0$), is closed in $O$, and is homeomorphic to $\bigsqcup_{i \in \mathbb{R}} N$.
- The off-zero part $B_0' = \{c_i(q_0(y)) : i \in \mathbb{R} \setminus \{0\}, y \in N\}$ of band $0$ misses $p_0$, is closed in $O$, and is homeomorphic to $\bigsqcup_{i \ne 0} N$.
- For each $k \in \mathbb{N}$, the set $F_k = \{\varphi(y) : y \in N, \|y - (0, 2)\|_\infty \ge 1/(k + 1)\}$ misses $p_0$, is closed in $O$ (as $\varphi$ is a closed embedding), and is homeomorphic to a closed subspace of $N$.

Because the Niemytzki plane is [countably metacompact](../niemytzki-plane/countably-metacompact.md), every closed subspace of $N$ is [countably metacompact](../../theorems/closed-subspace-countably-metacompact.md), and every disjoint sum of copies of $N$ is [countably metacompact](../../theorems/disjoint-sum-countably-metacompact.md). Since these countably many closed subspaces cover $O$, $(O, \tau_0)$ is countably metacompact by the [countable closed cover theorem for countable metacompactness](../../theorems/countably-metacompact-countable-closed-cover.md).

Because $O$ is an open countably metacompact subspace of $(X, \tau_K)$ with countably compact complement $\{p_0\}$, the space $(X, \tau_K)$ is countably metacompact by the theorem that [an open countably metacompact subspace with countably compact complement makes the space countably metacompact](../../theorems/open-countably-metacompact-countably-compact-complement.md). $\blacksquare$
