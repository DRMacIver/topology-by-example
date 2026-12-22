---
name: 'Private extensions preserve $\alpha_1$'
kind: transfer
operator: private-extension
clauses:
  - [~arg1.alpha-1, result.alpha-1]
status: lean
lean: TopologyByExample.PrivateExtension.alphaOne
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.PrivateExtension.alphaOne"
---
## Statement

If $X$ has [property $\alpha_1$](../properties/alpha-1.md), then so does its
[private extension](../operators/private-extension.md) $P(X)$.

## Proof

Let $S_n$ be countably infinite sets converging to $a\in P(X)$. Leaves are isolated, so $a$
is a point $x$ of $X$. The projection $\pi$ has fibres of three points. Hence each $\pi(S_n)$ is
infinite, and it converges to $x$ by continuity. Choose a countable $A'\subseteq\bigcup_n\pi(S_n)$
converging to $x$ with every $\pi(S_n)\setminus A'$ finite, and put
$$A=\pi^{-1}(A')\cap\bigcup_n S_n.$$
Then $S_n\setminus A$ is finite, as it lies over $\pi(S_n)\setminus A'$. In particular $A$ is infinite.
A neighbourhood of $x$ contains $\pi^{-1}(U)$ for some open $U\ni x$ in $X$, and only the
finitely many points of $A$ over $A'\setminus U$ can lie outside it. So $A$ converges to $x$. $\blacksquare$
