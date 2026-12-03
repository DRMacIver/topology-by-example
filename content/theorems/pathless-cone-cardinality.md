---
name: A lexicographic cone over a space of at least continuum cardinality has the cardinality of the space
kind: general
concerns: {operators: [pathless-cone]}
status: lean
lean: TopologyByExample.PathlessCone.cardinal_eq_of_continuum_le
---
## Statement

If $|X|\geq\mathfrak c$, then the uniform cone with lexicographic height over
$X$ has cardinality $|X|$.

## Proof

The cone is $\{v\}\cup\bigl(X\times(K\setminus\{0_K\})\bigr)$, and
$|K\setminus\{0_K\}|\leq|K|=\mathfrak c\leq|X|$, where
[$|K|=\mathfrak c$](../spaces/lexicographic-hilbert-cube/cardinality-c.md). In particular $X$ is infinite, so
the cone has at most $|X|\cdot|X|+1=|X|$ points. It has at least $|X|$ points
because $x\mapsto(x,1_K)$ is an injection of $X$ into it. $\blacksquare$
