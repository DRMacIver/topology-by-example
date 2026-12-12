---
value: false
status: lean
lean: TopologyByExample.ClosedLongRayCPlus.not_finitelyManyOrbits
---
Let $P$ consist of those points $x$ below the top for which $(-\infty,x)$ has no
countable cofinal subset. Each such point starts a block, since a positive real
coordinate can be approached by a sequence from below within its block. Thus $P$ is
well ordered.

For each block index $\alpha$, let $\beta$ be the least index for which
$(\alpha,\beta)$ contains uncountably many indices. Such a $\beta$ exists because the
tail above $\alpha$ has cardinality $\mathfrak c^+$ and every set of at most
$\mathfrak c$ indices is bounded. Choose $\mathfrak c$ indices in that tail and take
a strict upper bound. By minimality of $\beta$, each interval $(\alpha,\gamma]$ with
$\gamma<\beta$ is countable. A countable cofinal set below the start of block $\beta$
would project to a countable cofinal set of indices below $\beta$, covering
$(\alpha,\beta)$ by countably many such intervals. This is impossible, so the start
of block $\beta$ belongs to $P$. In particular $P$ is infinite.

Every homeomorphism is strictly monotone by connectedness and injectivity. It cannot
be decreasing. Above any point below the top there is a countable coinitial set
within the same block. A decreasing homeomorphism would therefore give a countable
cofinal set below any member of $P$ other than the least point. Thus every
homeomorphism is increasing and preserves $P$. The only order automorphism of a
well-order is the identity, so every point of $P$ forms a singleton orbit.
$\blacksquare$
