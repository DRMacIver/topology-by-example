---
name: A point without two branches forces a fixed point
kind: general
concerns:
  properties: [homeomorphism-fixed-point-property, path-connected]
status: lean
lean: TopologyByExample.TwoBranches.fixed_of_unique
---
## Statement

Say that $x\in X$ admits **two branches** if there are continuous maps
$f,g:[0,1]\to X$ with $f(0)=g(0)=x$ for which $f(s)=g(t)$ implies
$s=t=0$. Neither map need be injective.

If exactly one point $x$ lacks two branches, every continuous locally
injective surjection $p:X\to X$ fixes it. In fact $p^{-1}(x)=\{x\}$.

## Proof

Let $p(y)=x$. If two branches start at $y$, restrict both to short
initial intervals so that their images lie in a neighbourhood on
which $p$ is injective. Their composites with $p$, reparametrised
to the unit interval, give two branches at $x$. This is impossible,
so $y=x$. Surjectivity guarantees such a $y$. $\blacksquare$
