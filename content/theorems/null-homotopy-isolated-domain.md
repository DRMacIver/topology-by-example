---
name: A local criterion for null-homotopy on a space with at most one nonisolated point
kind: general
concerns:
  properties: [path-connected, semilocally-contractible]
status: lean
lean: TopologyByExample.nullhomotopic_of_isolated_elsewhere
---
## Statement

Let $p$ be a point of a space $D$ such that every other point is
isolated, and let $X$ be [path connected](../properties/path-connected.md).
A map is *null-homotopic* if it is
[homotopic](../glossary/homotopy-and-retract.md) to a constant map.

If $f\colon D\to X$ is continuous and $f(p)$ has a neighbourhood $V$
whose inclusion in $X$ is null-homotopic, then $f$ is null-homotopic.

## Proof

Take a homotopy from the inclusion $V\hookrightarrow X$ to a constant
$a\in X$. For $d\in f^{-1}(V)$ move $f(d)$ along this homotopy.
For each remaining $d$ choose any path from $f(d)$ to $a$ and follow
it over the same time interval. The resulting map on $D\times[0,1]$
is continuous along $\{p\}\times[0,1]$ since $f^{-1}(V)$ contains a
neighbourhood of $p$. At every other $d$ continuity follows from
continuity of a single path, since $\{d\}$ is open. $\blacksquare$
