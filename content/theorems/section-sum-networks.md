---
name: 'Continuous compact-covering images of spaces with a countable $k$-network have a countable $k$-network'
kind: general
concerns: {properties: [countable-k-network]}
status: lean
lean: TopologyByExample.SectionSum.network_image
---
## Statement

Let $f:X\to Y$ be a continuous map that is *compact-covering*, that is,
every [compact](../properties/compact.md) subset of $Y$ is the image of some
compact subset of $X$. If $X$ has a
[countable $k$-network](../properties/countable-k-network.md), then so
does $Y$.

## Proof

Take the images of the members of a countable $k$-network of $X$.
Given a compact $A\subseteq Y$ inside an open $V$, choose a compact
$B$ with $f(B)=A$. Cover $B$ by finitely many network members inside
$f^{-1}(V)$. Their images cover $A$ inside $V$. $\blacksquare$

For example, let $X(p,a)$ be a [marked sum](section-sum-density.md) of copies
of $K$ along a free ultrafilter $p$. The identity map from the ordinary sum
$\mathbb N\times K$ to $X(p,a)$ is compact-covering, because the two spaces
have [the same compact subsets](section-sum-compact.md). So $X(p,a)$ has a
countable $k$-network whenever the ordinary sum has one.
