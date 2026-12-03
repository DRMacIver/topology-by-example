---
name: Compactness of sequential inverse limits
kind: general
status: lean
lean: TopologyByExample.SequentialInverseLimit.isCompact_carrier
concerns:
  properties: [compact, t2]
references:
  - {source: nadler-continuum-theory, locator: "2.2–2.4, pp. 18–19"}
---
## Statement

Let $(X_n)_{n \ge 0}$ be a sequence of compact Hausdorff spaces with continuous bonding maps $f_n : X_{n+1} \to X_n$. Then their *inverse limit*, the subspace
$$L = \left\{x \in \prod_{n \ge 0} X_n : f_n(x_{n+1}) = x_n \text{ for every } n \in \mathbb{N}\right\}$$
of the product $\prod_{n \ge 0} X_n$, is compact.

## Proof

By Tychonoff's theorem, the product $\prod_{n \ge 0} X_n$ is compact. For each $n \in \mathbb{N}$, the maps $x \mapsto f_n(x_{n+1})$ and $x \mapsto x_n$ from $\prod_{k \ge 0} X_k$ to the Hausdorff space $X_n$ are continuous, so the set $\{x \in \prod_{k \ge 0} X_k : f_n(x_{n+1}) = x_n\}$ is closed in the product. Their intersection $L$ is therefore a closed subset of a compact space, hence compact. $\blacksquare$
