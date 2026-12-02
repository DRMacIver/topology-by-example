---
name: Uniform control from small fibres on a compact domain
kind: general
status: lean
lean: TopologyByExample.ArcLike.HasSmallFibers.exists_uniform_control
references:
  - {source: nadler-continuum-theory, locator: "2.33, pp. 31–32"}
---
## Statement

Let $X$ be a compact metric space, let $Y$ be a metric space, and let
$f:X\to Y$ be continuous. Suppose that points in the same fibre of $f$
have distance less than $\varepsilon$.
There is $\delta>0$ such that
$$d_Y(f(x),f(y))<\delta\quad\Longrightarrow\quad d_X(x,y)<\varepsilon.$$

## Proof

The set $K=\{(x,y)\in X^2:d_X(x,y)\ge\varepsilon\}$ is compact.
If $K$ is empty, any positive $\delta$ works. Otherwise the continuous
function $(x,y)\mapsto d_Y(f(x),f(y))$ attains a minimum on $K$.
This minimum is positive: a zero would give two points in one fibre at
distance at least $\varepsilon$. Take $\delta$ to be this minimum.
$\blacksquare$
