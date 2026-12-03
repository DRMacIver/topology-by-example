---
name: Arbitrary products of realcompact spaces are realcompact
kind: general
status: lean
lean: TopologyByExample.RealcompactSpace.pi
references:
- source: gillman-jerison
  locator: Theorem 8.11
concerns:
  properties:
  - realcompact
  operators:
  - product
  - countable-power
---
## Statement

If $(X_i)_{i \in A}$ is a family of [realcompact](../properties/realcompact.md)
spaces, then the product $\prod_{i \in A} X_i$ is realcompact.

## Proof

For each $i \in A$, choose an index set $J_i$ and a closed embedding
$e_i : X_i \to \mathbb{R}^{J_i}$. The product map
$$
e : \prod_{i \in A} X_i \to \prod_{i \in A} \mathbb{R}^{J_i}, \qquad
e\bigl((x_i)_{i \in A}\bigr) = \bigl(e_i(x_i)\bigr)_{i \in A},
$$
is an embedding whose image is
$\bigcap_{i \in A} \pi_i^{-1}(e_i(X_i))$, where
$\pi_i : \prod_{k \in A} \mathbb{R}^{J_k} \to \mathbb{R}^{J_i}$ is the $i$-th
projection. Since each $e_i(X_i)$ is closed in $\mathbb{R}^{J_i}$, the image of
$e$ is closed. Composing $e$ with the canonical homeomorphism
$\prod_{i \in A} \mathbb{R}^{J_i} \cong \mathbb{R}^{\bigsqcup_{i \in A} J_i}$
yields a closed embedding of $\prod_{i \in A} X_i$ into a product of copies of
$\mathbb{R}$, so $\prod_{i \in A} X_i$ is realcompact. $\blacksquare$
