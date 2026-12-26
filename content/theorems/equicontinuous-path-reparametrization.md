---
name: A common modulus of continuity for a family of paths
kind: general
concerns:
  properties: [metrizable, path-connected]
status: lean
lean: TopologyByExample.UniformPaths.BoundedSubdivisions.reparametrize
---
## Statement

Let $P$ be a family of paths in a metric space. Suppose that for each
$\varepsilon>0$ there is an $n$ such that the domain $[0,1]$ of every
$p\in P$ can be divided into $n$ intervals on each of which $p$ has
oscillation less than $\varepsilon$. The division points may depend
on $p$. Then one can reparametrize each path by an increasing
homeomorphism of $[0,1]$ so that the resulting family is uniformly
equicontinuous.

## Proof

For $k\ge 0$ choose a common number $n_k$ of intervals for oscillation
less than $1/(k+1)$. For each path $p$ let $v_k$ carry its chosen
division points at this scale to $i/n_k$, linearly between consecutive
points. Give the original parameter $s$ the new value
$$
w(s)=\frac{1}{3}\left(s+\sum_{k=0}^{\infty}2^{-k}v_k(s)\right).
$$
The series converges uniformly. The function $w$ is strictly increasing
and continuous, with $w(0)=0$ and $w(1)=1$.

If $|w(s)-w(t)|<2^{-k}/(3n_k)$, monotonicity of every summand gives
$|v_k(s)-v_k(t)|<1/n_k$. The points $s,t$ lie in the same interval
of the chosen division or in adjacent ones. Their images therefore
have distance less than $2/(k+1)$. These estimates are independent
of the path and prove uniform equicontinuity of the paths
$p\circ w^{-1}$. $\blacksquare$
