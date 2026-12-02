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
$|K|=\mathfrak c\leq|X|$. Since $X$ is infinite,
$|X|\leq|C_K(X)|\leq|X|\cdot|X|+|X|=|X|$. $\blacksquare$
