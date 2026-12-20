---
name: 'Characterlessness is equivalent to simultaneous approximation'
kind: general
status: lean
lean: TopologyByExample.GlasnerStudy.simultaneous_iff
concerns:
  properties: [first-countable, admits-topological-group-structure]
  spaces: [circle]
---
## Statement

Suppose $t$ generates a [first countable](../properties/first-countable.md)
topological group $G$ densely. Every continuous homomorphism from
$G$ to the [circle](../spaces/circle/index.md)
$\mathbb T=\mathbb R/\mathbb Z$ is trivial if and only if, for
each sequence $(\alpha_j)$ in $\mathbb T$, there are integers
$u_k$ with $t^{u_k}\to t$ and $u_k\alpha_j\to0$ for all $j$.

## Proof

*From trivial characters to limits.* Put $K=\mathbb T^{\mathbb N}$
and $b(n)=(n\alpha_j)_j$. The pair $(t,0)$
[belongs to the closure](characterless-pairs.md) of
$\{(t^n,b(n)):n\in\mathbb Z\}$. The product $G\times K$ is first
countable, so some sequence of these pairs converges to $(t,0)$.
Reading off coordinates gives the required limits.

*From limits to trivial characters.* Apply the
[character test](simultaneous-rotation-characters.md), using a
constant sequence for each proposed character. $\blacksquare$
