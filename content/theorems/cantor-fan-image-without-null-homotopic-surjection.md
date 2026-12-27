---
name: A continuous image of the Cantor fan with no null-homotopic self-surjection
kind: general
concerns:
  spaces: [cantor-set]
  properties: [compact, metrizable, path-connected, contractible]
status: lean
lean: TopologyByExample.SpokedCircle.counterexample
---
## Statement

A map $g\colon X\to X$ is *null-homotopic* if there is a continuous
$H\colon X\times[0,1]\to X$ with $H(\cdot,0)$ constant and
$H(\cdot,1)=g$. A space admitting a null-homotopic continuous surjection
onto itself is called *$G$-contractible*.

There exists a [path connected](../properties/path-connected.md)
compact metric space with at least two points which is
[uniformly pathwise connected and a continuous image of the Cantor fan](cantor-fan-uniform-paths.md)
but is not $G$-contractible.

## Proof

Take the [spoked circle](spoked-circle-lift-obstruction.md) $X$ with
the notation of its construction.

*The covering paths.* The continuous map $\Phi$ has compact domain
$D\times I$. Its image $X$ is compact and metrizable, being a subspace
of the countable product $A\times I^{\mathbb Q}$ of metrizable spaces.
It contains the circle $A\times\{0\}$. All the paths $\Phi(d,\cdot)$
start at the same point $o$ and together cover $X$, so $X$ is path
connected.

Given $x,y\in X$, fix paths from $x$ to $o$ and from $o$ to $y$.
Between them insert a trip out and back along $\Phi(d,\cdot)$, allowing
$d$ to vary over $D$. Give each of the four paths a quarter of the
time. The resulting family covers $X$ and is jointly continuous on
the compact metric space $D\times I$. Uniform continuity gives a common
equal subdivision with arbitrarily small oscillation on each piece.
This proves uniform pathwise connectedness, and hence $X$ is a
[continuous image of the Cantor fan](cantor-fan-uniform-paths.md).

*A null-homotopy would give a lift.* Suppose that $g$ is a surjection
with a homotopy $H$ as in the statement. Put $h=\pi\circ H$, where
$\pi$ is the projection to $A=\mathbb R/\mathbb Z$. By uniform
continuity choose $0=t_0<\dots<t_n=1$ so that for all $x$ each
difference $h(x,t_{i+1})-h(x,t_i)$ belongs to the open arc of residues
of $(-1/2,1/2)$. Its representative $s_i(x)$ in that interval depends
continuously on $x$, since reduction modulo one is an open map and
injective there. Choose a real representative $s$ of the constant
value $h(x,0)$. The continuous function

$$
L(x)=s+\sum_{i=0}^{n-1}s_i(x)
$$

satisfies $[L(x)]=h(x,1)=\pi(g(x))$ by telescoping. This contradicts
the [obstruction to lifting the projection of a surjection](spoked-circle-lift-obstruction.md).
$\blacksquare$
