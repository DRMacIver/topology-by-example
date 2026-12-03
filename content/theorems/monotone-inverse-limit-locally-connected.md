---
name: Local connectedness of monotone inverse limits
kind: general
status: lean
lean: TopologyByExample.SequentialInverseLimit.locallyConnectedSpace_of_monotone
references:
- source: nadler-continuum-theory
  locator: 8.47, p. 137
---
## Statement

A continuous map is *monotone* if each of its fibres is connected. A sequential inverse limit of compact Hausdorff locally connected spaces with surjective monotone bonding maps is locally connected.

## Proof

Write $L$ for the inverse limit of $(X_n, f_n)$ and $\pi_n : L \to X_n$ for its coordinate projections. If $L$ is empty, local connectedness holds vacuously; otherwise let $x \in L$ and let $U$ be a neighbourhood of $x$ in $L$.

The set $K = L \setminus \operatorname{int}(U)$ is closed in the [compact](sequential-inverse-limit-compact.md) space $L$, hence compact, and $x \notin K$. Because compact subsets of $L$ are [determined by their projections](compact-subsets-inverse-limit-projections.md), there is an $n \in \mathbb{N}$ such that $\pi_n(x) \notin \pi_n(K)$. Since $\pi_n(K)$ is compact in the Hausdorff space $X_n$, it is closed, so $V = X_n \setminus \pi_n(K)$ is an open neighbourhood of $\pi_n(x)$ with $\pi_n^{-1}(V) \subseteq \operatorname{int}(U) \subseteq U$.

Because $X_n$ is locally connected, there is a connected open neighbourhood $W$ of $\pi_n(x)$ with $W \subseteq V$. The continuous map $\pi_n : L \to X_n$ from a compact space to a Hausdorff space is closed, is [surjective](sequential-inverse-limit-projections.md), and has [connected fibres](monotone-inverse-limit-projection-fibers.md). By the [connected-preimage theorem](closed-monotone-map-connected-preimages.md), $\pi_n^{-1}(W)$ is a connected open neighbourhood of $x$ contained in $\pi_n^{-1}(V) \subseteq U$. Hence $L$ is locally connected. $\blacksquare$
