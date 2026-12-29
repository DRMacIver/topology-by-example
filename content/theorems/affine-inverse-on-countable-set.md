---
name: Making an inverse locally affine at countably many points
kind: general
concerns: {properties: [compact, locally-n-euclidean]}
status: lean
lean: TopologyByExample.FixedPointIndex.Sweep.LocalIsolation.install_sequence
---
## Statement

Give $E=\mathbb R^m\times\mathbb R$ the maximum norm. Let $H$ be
a homeomorphism of $E$ with [compact](../properties/compact.md)
support, $U$ an open set and $p_0,p_1,\ldots$ a sequence of points
of $E$.

For every $\varepsilon>0$ there is a homeomorphism $L$ of $E$
fixing the complement of $U$ and moving each point by less than
$\varepsilon$ such that $(LH)^{-1}$ is affine in a neighbourhood
of each $p_n$ belonging to $U$.

## Proof

First consider a single point $p\in U$. Put $x=H^{-1}(p)$.
Realise the translation by $p-x$ near $x$ by a compactly supported
homeomorphism $T$. Indeed, for $r>\|p-x\|$ multiply the translation
vector by a function of distance from $x$ which is one up to $r$,
falls linearly to zero at $2r$ and stays zero. The added term has
Lipschitz constant less than one, so the contraction mapping
theorem gives a continuous inverse.

The compactly supported homeomorphism $TH^{-1}$ fixes $p$. Conjugate
it by a radial homeomorphism about $p$ which is the identity near
$p$ and squeezes its support into an arbitrarily small ball about
$p$ with closure in $U$. An increasing piecewise linear change of
radius suffices. The conjugate $A$ agrees with $TH^{-1}$ near $p$,
so $AH$ agrees with $T$ near $x$ and its inverse is affine near $p$.

Start with $F_0=H$ and an empty closed set of protected points.
At stage $n$ the inverse of $F_n$ is locally affine at every
protected point. Skip $p_n$ if it lies outside $U$. If $p_n$
is in $U$ and unprotected, apply the preceding construction to
$F_n$ in the open set left after deleting the protected points
from $U$. Set $F_{n+1}=AF_n$. If $p_n$ is already protected,
leave the map unchanged. In either case in $U$, add to the
protected set a small closed ball about $p_n$ throughout which
the new inverse is locally affine. Every later inverse agrees
with this one on the ball.

Each $F_n$ still has compact support. Its inverse is uniformly
continuous, so by taking the support of $A$ small enough we can
bound the successive changes of both the maps and their inverses
uniformly by $\varepsilon 2^{-n}/4$. Both sequences converge
uniformly. Passing to the limit in the two inverse identities
shows that their limits are a homeomorphism $F$ and its inverse.
The inverse retains the affine neighbourhoods on the protected
balls and agrees with $H^{-1}$ off $U$. Thus $L=FH^{-1}$ fixes
the complement of $U$, and the sum of the bounds gives
$\|L(y)-y\|\le\varepsilon/2$. $\blacksquare$
