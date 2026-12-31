---
name: Measuring time along the first iterates of a set with sparse returns
kind: general
concerns: {properties: [compact, metrizable, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.PlaneReturns.Sparse.time
---
## Statement

Let $f$ be a homeomorphism of a metric space $X$ and
$D\subseteq X$ [compact](../properties/compact.md).
Suppose no point of $D$ has period at most $N$ and every
orbit visits $D$ at most three times in any $N+1$ consecutive
terms. Take a nonnegative integer $m$ with $3m\le N$.

There is an open neighbourhood $U$ of $D$ and a continuous
$r:X\to[0,3m]$ such that
$$
 r(f^i(x))=r(x)+i\qquad(x\in U,\ 0\le i\le m).
$$
The equation applies even when $f^i(x)$ lies outside $U$.

## Proof

For $m=0$ take $r=0$. Otherwise let
$$
 K=\bigcup_{i=0}^{m-1} f^i(D).
$$
Suppose there are $3m+1$ consecutive terms of an orbit in $K$.
Write the first as $f^i(x)$ with $x\in D$ and $0\le i<m$.
For each $0\le j\le 2m$, the point $f^{j+m}(x)$ belongs to
$K$, since it is $j+m-i$ steps from that first term.
Thus $f^{j+m}(x)=f^a(z)$ for some $0\le a<m$ and $z\in D$.
By injectivity $f^{j+m-a}(x)=z$, giving a visit to $D$ at
a time strictly above $j$ and at most $j+m$. Starting from
time zero and repeating three times contradicts the visit bound.

The [continuous time construction](continuous-orbit-time.md)
therefore gives $r$ with values in $[0,3m]$ increasing by
one at every step starting in an open neighbourhood $V$ of
$K$. Take $U=\bigcap_{i=0}^{m-1}f^{-i}(V)$ and add the
successive increments. $\blacksquare$
