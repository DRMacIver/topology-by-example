---
name: Private extensions preserve countable tightness
kind: transfer
operator: private-extension
clauses:
  - [~arg1.countable-tightness, result.countable-tightness]
status: lean
lean: TopologyByExample.PrivateExtension.countablyTight
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.PrivateExtension.countablyTight"
---
## Statement

The [private extension](../operators/private-extension.md) $P(X)$ of a [countably tight](../properties/countable-tightness.md)
space $X$ is countably tight.

## Proof

Let $a$ lie in the closure of $A\subseteq P(X)$. If $a$ is a leaf it is isolated, so $a\in A$.
Otherwise $a=x\in X$, and $x$ lies in the closure of $\pi(A)$ by continuity of the
projection $\pi$. Choose a countable $D\subseteq\pi(A)$ with $x\in\overline{D}$ and one point of
$A$ over each point of $D$, forming a countable set $D'\subseteq A$. A neighbourhood of $x$ contains
$\pi^{-1}(U)$ for some open $U\ni x$ in $X$. It therefore contains the chosen point over
any member of $D\cap U$. So $x\in\overline{D'}$. $\blacksquare$
