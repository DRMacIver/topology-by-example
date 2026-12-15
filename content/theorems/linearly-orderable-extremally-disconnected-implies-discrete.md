---
name: Extremally disconnected linearly orderable spaces are discrete
kind: implication
hypotheses: [linearly-orderable, extremally-disconnected]
conclusion: discrete
status: lean
lean: TopologyByExample.discreteTopology_of_extremallyDisconnected_orderTopology
lean_proof: "by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact TopologyByExample.discreteTopology_of_extremallyDisconnected_orderTopology"
---
## Statement

Every [extremally disconnected](../properties/extremally-disconnected.md) [linearly orderable](../properties/linearly-orderable.md) space is [discrete](../properties/discrete.md).

## Proof

Let $X$ carry the order topology of a linear order $<$ and be extremally disconnected. We show that no point $x$ lies in the closure of $I = \{y : y < x\}$. The reversed order has the same order topology, so the same holds for $\{y : y > x\}$. Then each $x$ has neighbourhoods $U$ missing $\{y : y < x\}$ and $V$ missing $\{y : y > x\}$, and $U \cap V = \{x\}$ is open.

Suppose $x \in \overline{I}$. Then $I$ has no greatest element: if $g$ were one, the open set $\{z : z > g\}$ would contain $x$ and miss $I$. By Zorn's lemma $I$ has a cofinal well-ordered subset $M$, which has no greatest element either; list it increasingly as $(m_\alpha)_{\alpha < \lambda}$, where $\lambda$ is a limit ordinal. Every ordinal is uniquely $\delta + k$ with $\delta$ zero or a limit and $k$ finite; write $\alpha \equiv r \pmod 4$ when $k \equiv r \pmod 4$. Put
$$A = \bigcup_{\alpha \equiv 0 \ (4)} (m_\alpha, m_{\alpha+2}), \qquad B = \bigcup_{\alpha \equiv 2 \ (4)} (m_\alpha, m_{\alpha+2}),$$
the unions over $\alpha < \lambda$. These are open subsets of $I$. They are disjoint: for $\alpha < \alpha'$ with $\alpha, \alpha'$ even we have $\alpha + 2 \le \alpha'$, so $(m_\alpha, m_{\alpha+2})$ and $(m_{\alpha'}, m_{\alpha'+2})$ are disjoint. Each interval $(m_\alpha, m_{\alpha+2})$ contains $m_{\alpha+1}$. For every $c \in I$ there is $\beta < \lambda$ with $m_\beta > c$, and then some $\alpha \ge \beta$ with $\alpha \equiv 0 \pmod 4$ (and some with $\alpha \equiv 2$), since $\lambda$ is a limit; so $A$ and $B$ both contain points above every point of $I$.

Hence $x \in \overline{A} \cap \overline{B}$: every neighbourhood of $x$ contains a convex open set $J \ni x$ (an open interval, an open ray or $X$); since $x \in \overline{I}$, $J$ contains some $c \in I$, and then $J$ contains every point $z$ with $c \le z < x$, in particular points of $A$ and of $B$. But in an [extremally disconnected](../properties/extremally-disconnected.md) space disjoint open sets have disjoint closures. This contradiction completes the proof. $\blacksquare$
