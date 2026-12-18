---
name: The open extension of a nontrivial injectively path connected space is injectively path connected
kind: transfer
operator: open-extension
clauses:
  - [~arg1.injectively-path-connected, result.injectively-path-connected]
conditions: [arg1.nontrivial]
status: lean
lean: TopologyByExample.OpenExtension.injectivelyPathConnectedSpace
lean_proof: "fun _ ↦ TopologyByExample.OpenExtension.injectivelyPathConnectedSpace"
---
## Statement

If $X$ is [injectively path connected](../properties/injectively-path-connected.md) and has at least two points, then its [open extension](../operators/open-extension.md) is injectively path connected.

## Proof

Write $X^*$ for the open extension of $X$ and $p$ for the added point. Any injective path in $X$ remains an injective path in $X^*$ under the continuous inclusion $X \hookrightarrow X^*$, so any two distinct points of $X$ are joined by an injective path in $X^*$.

Now let $x \in X$. Because $X$ has at least two points, there is a point $y \in X$ with $y \ne x$; since $X$ is injectively path connected, choose an injective path $f : I \to X$ from $y$ to $x$. Define $g : I \to X^*$ by $g(0) = p$ and $g(t) = f(t)$ for $t \in (0, 1]$. Because $f$ is injective and takes values in $X$ while $p \notin X$, the map $g$ is injective. To check continuity, let $U \subseteq X^*$ be open: if $p \in U$, then $U = X^*$ by definition of the open extension, so $g^{-1}(U) = I$; if $p \notin U$, then $U$ is open in $X$ and $g^{-1}(U) = f^{-1}(U) \setminus \{0\}$, which is open in $I$. Thus $g$ is an injective path from $p$ to $x$, and $t \mapsto g(1 - t)$ is an injective path from $x$ to $p$. Therefore $X^*$ is injectively path connected. $\blacksquare$

The hypothesis that $X$ has at least two points is necessary: the open extension of a one-point space has only two points, so it admits no injection from $I$ and is not injectively path connected.
