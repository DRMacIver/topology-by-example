---
name: Vertical lines over several initial chains
kind: general
concerns: {properties: [artinian, finite, t0, connected]}
status: lean
lean: TopologyByExample.InitialChains.preserves
---
## Statement

Let $X$ be a [finite](../properties/finite.md) T₀ space of size
$n$ and $Y$ a [connected](../properties/connected.md)
[Artinian](../properties/artinian.md) T₀ space. Order points by
$u\le v$ if $v\in\overline{\{u\}}$. Suppose each minimal point $b$
of $Y$ starts a chain $b=b_0<\dots<b_{n+1}$ such that
$\downarrow b_{n+1}$ consists of exactly these points and every
other point above $b$ lies above $b_{n+1}$.

Every homeomorphism of $X\times Y$ permutes the vertical lines
$\{x\}\times Y$.

## Proof

Write $M$ for the set of minimal points of $Y$. Each $y\in Y$
lies above some $b\in M$, since the least open neighbourhoods
of points below $y$ have a minimal member.

For a homeomorphism $e$ and fixed $x,b$, the points $e(x,b_i)$
have the same first coordinate by the
[rectangle argument](product-initial-chain-vertical-lines.md).
If $e(x,b)=(a,t)$ with $t$ nonminimal, choose a minimal $c<t$.
Then $(a,c_0)$ and $(a,c_1)$ lie below $(a,t)$. Their preimages
agree in the first coordinate by the same argument for the inverse,
and both have second coordinate $b$, a contradiction. Thus
$X\times M$ is invariant in both directions.

Take $b\in M$ below $y$. If $e(x,b)=(u,j)$ and $e(x,y)=(v,k)$,
then $(v,j)$ lies between these two images. Its preimage therefore
has first coordinate $x$ and second coordinate a minimal point
above $b$. This forces the preimage to be $(x,b)$ and $v=u$.
Consequently for fixed $x$ the first coordinate of $e(x,y)$
is constant on comparable pairs of arguments $y$. It is locally
constant since $Y$ is Alexandrov, and hence constant by connectedness.
The inverse has the same property. $\blacksquare$
