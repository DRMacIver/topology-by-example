---
name: A space that is Hausdorff and Rothberger is totally path disconnected
kind: implication
hypotheses:
- t2
- rothberger
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.ForbiddenTriples.a6_2
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a6_2 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is Hausdorff](../properties/t2.md) and [is Rothberger](../properties/rothberger.md), then $X$ [is totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

If a path joined distinct points in the Hausdorff space $X$, the
[path would contain an arc](hausdorff-path-contains-arc.md). Its
parametrisation $f\colon[0,1]\to X$ is a homeomorphism onto its image
$A$, and $A$ is closed, by compactness and the Hausdorff property.

For each $n\ge 0$ cover $[0,1]$ by relatively open intervals $J$ of
length less than $2^{-n-2}$. The sets $(X\setminus A)\cup f(J)$ form
an open cover of $X$, since each has complement closed in $A$.
A Rothberger selection from these covers would give one interval
$J_n$ for each $n$ with $\bigcup_n J_n=[0,1]$. But the sum of their
lengths is at most $\sum_{n\ge 0}2^{-n-2}=1/2$, too small to cover
the unit interval. $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) is Rothberger and is Hausdorff.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is Rothberger and is not totally path disconnected.
* [The circle](../spaces/circle/index.md) is Hausdorff and is not totally path disconnected.
