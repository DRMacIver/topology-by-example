---
name: 'A fixed point from derived sets and local compactness'
kind: general
concerns: {properties: [homeomorphism-fixed-point-property, weakly-locally-compact], operators: [sum]}
status: lean
lean: TopologyByExample.sum_fixed_of_derived
---
## Statement

For a space $Z$ let $Z^{(0)} = Z$ and let $Z^{(n+1)}$ be the set of points of $Z^{(n)}$ that are not isolated in $Z^{(n)}$. Let $X$
be a space in which every point with a compact neighbourhood is isolated, and let $Y$ be a
[weakly locally compact](../properties/weakly-locally-compact.md) space. Let $S \subseteq \mathbb N$ contain some $n \ge 1$, and suppose that $\bigcap_{n \in S} Y^{(n)}$ has exactly
one point $p$. Then every homeomorphism of $X \sqcup Y$ fixes $p$.

## Proof

Let $Z = X \sqcup Y$ and let $f$ be a homeomorphism of $Z$. Since $X$ and $Y$ are open in $Z$, we have $Z^{(n)} = X^{(n)} \sqcup Y^{(n)}$ for all
$n$ by induction. The homeomorphism $f$ preserves each $Z^{(n)}$, so $f(p) \in \bigcap_{n \in S} Z^{(n)}$. The point $f(p)$ has a compact
neighbourhood in $Z$, because $p$ has one.

Suppose that $f(p) \in X$. Since $X$ is closed in $Z$, the point $f(p)$ has a compact neighbourhood in $X$, so it is isolated in $X$ by
assumption. But $f(p) \in X^{(n)} \subseteq X^{(1)}$ for some $n \ge 1$, which is a contradiction. So $f(p) \in \bigcap_{n \in S} Y^{(n)} = \{p\}$. $\blacksquare$
