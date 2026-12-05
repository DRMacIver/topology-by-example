---
name: A disjoint sum is realcompact iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: realcompact
axioms: []
status: lean
lean: TopologyByExample.realcompactSpace_sum_iff
references:
  - {source: engelking, locator: "Theorem 3.11.4 and Section 2.2"}
---
## Statement

The disjoint sum $X \sqcup Y$ is [realcompact](../properties/realcompact.md) if
and only if $X$ and $Y$ are both realcompact.

## Proof

*If $X$ and $Y$ are realcompact.* Let $e_X : X \to \mathbb{R}^{C(X, \mathbb{R})}$
and $e_Y : Y \to \mathbb{R}^{C(Y, \mathbb{R})}$ be the evaluation closed
embeddings. Define $f : X \sqcup Y \to \mathbb{R}^{C(X, \mathbb{R}) \sqcup C(Y, \mathbb{R}) \sqcup \{*\}}$
by setting $f(\mathrm{inl}(x)) = (e_X(x), 0, 0)$ and
$f(\mathrm{inr}(y)) = (0, e_Y(y), 1)$. Then $f$ is continuous and injective
(the last coordinate separates the two summands), and the image of every closed
subset $S \subseteq X \sqcup Y$ is the union of the closed images of
$S \cap X$ and $S \cap Y$, so $f$ is a closed embedding into a power of
$\mathbb{R}$. Hence $X \sqcup Y$ is realcompact.

*If $X \sqcup Y$ is realcompact.* Both summands embed as closed subspaces of
$X \sqcup Y$, so both are [realcompact](realcompact-closed-subspaces.md).
$\blacksquare$
