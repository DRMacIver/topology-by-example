---
name: Monotone inverse limits of dendrites
kind: general
status: lean
lean: TopologyByExample.SequentialInverseLimit.dendriteSpace
references:
- source: nadler-continuum-theory
  locator: 10.36, pp. 180–181
---
## Statement

A sequential inverse limit of [dendrites](dendrite-hereditary-unicoherence.md) with [monotone](monotone-inverse-limit-locally-connected.md) bonding maps is a dendrite.

## Proof

Let $(X_n, f_n)$ be an inverse sequence of dendrites with monotone bonding maps $f_n : X_{n+1} \to X_n$, let $L$ be its inverse limit, and let $\pi_n : L \to X_n$ be the coordinate projections. Because each $X_n$ is a nonempty compact connected metrizable space, $L$ is [nonempty](sequential-inverse-limit-nonempty.md), [compact](sequential-inverse-limit-compact.md), [connected](sequential-inverse-limit-connected.md) and metrizable (as a subspace of the countable product $\prod_{n \in \mathbb{N}} X_n$). Since each dendrite $X_n$ is [hereditarily unicoherent](dendrite-hereditary-unicoherence.md), the inverse limit $L$ is [hereditarily unicoherent](hereditary-unicoherence-inverse-limits.md).

For each $n \in \mathbb{N}$, set $Y_n = \pi_n(L) \subseteq X_n$. Each $Y_n$ is a nonempty compact connected subset of $X_n$, hence a [dendrite](dendrite-subcontinua.md) and in particular locally connected. Because $f_n \circ \pi_{n+1} = \pi_n$, each bonding map restricts to a surjection $g_n : Y_{n+1} \to Y_n$. For any $y \in Y_n$, the fibre $g_n^{-1}(\{y\}) = Y_{n+1} \cap f_n^{-1}(\{y\})$ is the intersection of two compact connected subsets of the hereditarily unicoherent space $X_{n+1}$, so it is connected; thus each $g_n$ is monotone.

Every point $x \in L$ satisfies $\pi_n(x) \in Y_n$ for all $n$, so the inverse limit of $(Y_n, g_n)$ coincides with $L$ as a subspace of $\prod_{n \in \mathbb{N}} X_n$. By the [local connectedness theorem for surjective monotone inverse limits](monotone-inverse-limit-locally-connected.md), $L$ is locally connected. By the [characterisation of dendrites](dendrite-hereditary-unicoherence.md), $L$ is a dendrite. $\blacksquare$
