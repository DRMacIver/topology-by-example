---
name: 'Maps into a cofinite space with a nonconstant path extend from closed subsets of metric spaces'
kind: general
concerns:
  properties: [has-cofinite-topology, totally-path-disconnected]
status: lean
lean: TopologyByExample.HasCofiniteTopology.extend
---
## Statement

Let $X$ have the [cofinite topology](../properties/has-cofinite-topology.md)
and admit a [nonconstant path](../properties/totally-path-disconnected.md).
If $A$ is a closed subset of a metric space $Y$, every continuous
map $f\colon A\to X$ extends continuously to $Y$.

## Proof

Take a path with distinct endpoints. Since points of $X$ are closed,
there is a last time the path visits its starting point. Restrict to
the interval from this time to the end and reparametrise linearly.
The resulting path $q$ has $q(t)=q(0)$ only for $t=0$.

If $A$ is empty take a constant extension. Otherwise put
$r(y)=\min\{1,d(y,A)\}$ and extend $f$ by $q(r(y))$ outside $A$.
For $x=q(0)$ the fibre of the extension is $f^{-1}(x)$, closed in $Y$
since $A$ is closed. For every other $x$ the fibre is the union of
$f^{-1}(x)$ and $(q\circ r)^{-1}(x)$, also closed. This gives
continuity, since every proper closed subset of $X$ is finite. $\blacksquare$
