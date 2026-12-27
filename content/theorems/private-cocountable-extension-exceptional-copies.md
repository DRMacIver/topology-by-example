---
name: Metrizable images and the private projection
kind: general
concerns: {properties: [metrizable, lindelof]}
status: lean
lean: TopologyByExample.PrivateCocountableExtension.countable_disagreement
---
## Statement

Let $X$ be nonempty and [Lindelöf](../properties/lindelof.md).
If $f$ maps the [private co-countable extension](../operators/private-cocountable-extension.md)
$P(X,N)$ continuously to a [metrizable](../properties/metrizable.md) space,
then on all but countably many copies of $N$ each point has the same value
under $f$ as the point of $X$ to which that copy belongs.

## Proof

First suppose an open set $U$ contains the base $X$. For each $x\in X$
there is an open neighbourhood $W_x$ in $X$ such that $U$ contains all
but countably many copies over $W_x$. Choose countably many of the
$W_x$ covering $X$. Only countably many copies can fail to lie in $U$.

Write $\pi$ for the projection and put $g=(f|_X)\circ\pi$. Choose a
compatible metric $d$ on the target. Each open set
$\{p:d(f(p),g(p))<1/n\}$, $n\ge1$, contains $X$. Collecting the exceptions
over all $n$ leaves countably many copies, and everywhere else $f=g$. $\blacksquare$
