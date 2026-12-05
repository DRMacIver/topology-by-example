---
name: Closed-point wedges and sequential compactness
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.sequentially-compact, ~arg2.sequentially-compact, result.sequentially-compact]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.sequentially-compact, arg1.sequentially-compact]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.sequentially-compact, arg2.sequentially-compact]
status: lean
lean: TopologyByExample.ClosedPointWedge.seqCompactSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.seqCompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.seqCompactSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.seqCompactSpace_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each [have a closed point](../properties/has-closed-point.md), the [closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is [sequentially compact](../properties/sequentially-compact.md) if and only if both $X$ and $Y$ are sequentially compact.

## Proof

Let $x_0 \in X$ and $y_0 \in Y$ be the canonical closed basepoints identified in $X \vee Y$, and write $i_X : X \to X \vee Y$ and $i_Y : Y \to X \vee Y$ for the canonical inclusions.

*If $X$ and $Y$ are sequentially compact.* Let $(z_n)$ be a sequence in $X \vee Y$. Because $X \vee Y = i_X(X) \cup i_Y(Y)$, infinitely many terms lie in $i_X(X)$ or infinitely many lie in $i_Y(Y)$. Passing to a subsequence, assume $z_{n_k} = i_X(x_k)$ for all $k$ (exchanging the roles of $X$ and $Y$ handles the other case). Since $X$ is sequentially compact, $(x_k)$ has a convergent subsequence $x_{k_j} \to x$ in $X$. By continuity of $i_X$, the subsequence $z_{n_{k_j}} = i_X(x_{k_j})$ converges to $i_X(x)$ in $X \vee Y$.

*If $X \vee Y$ is sequentially compact.* Let $(x_n)$ be a sequence in $X$. The sequence $(i_X(x_n))$ in $X \vee Y$ has a convergent subsequence $i_X(x_{n_k}) \to z$. Applying the continuous retraction $r_X : X \vee Y \to X$ that fixes $X$ and sends $Y$ to $x_0$ gives $x_{n_k} = r_X(i_X(x_{n_k})) \to r_X(z)$, so $X$ is sequentially compact. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
