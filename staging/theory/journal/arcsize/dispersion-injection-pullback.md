---
name: "A continuous injection pulls back any dispersion set"
kind: general
concerns:
  properties: [totally-disconnected, has-countable-dispersion-set]
status: lean
lean: TopologyByExample.ArcSize.pullback
---
## Statement

Suppose $f:S\to X$ is continuous and injective. A dispersion set
is a set with totally disconnected complement. If $D$ is a dispersion
set in $X$, then $f^{-1}(D)$ is a dispersion set in $S$.

## Proof

A connected set in $S\setminus f^{-1}(D)$ has connected image in
$X\setminus D$. Thus its image has at most one point. By injectivity
the same holds for the set itself.

In particular a dispersion set of cardinality at most $\lambda$ pulls
back to one of cardinality at most $\lambda$, since restriction of $f$
gives an injection of $f^{-1}(D)$ into $D$. $\blacksquare$
