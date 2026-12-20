---
name: A compact regular domain and a compact range suffice for continuity
kind: general
concerns:
  properties: [compact, regular, countable, sequential, unique-sequential-limits]
status: lean
lean: TopologyByExample.continuous_of_compact_of_countable_closed_preimages
---
## Statement

Let $X$ be [sequential](../properties/sequential.md) with
[unique sequential limits](../properties/unique-sequential-limits.md)
and $Y$ [compact](../properties/compact.md) and
[regular](../properties/regular.md). If $f\colon Y\to X$ has compact
range and closed inverse images of countable closed sets, it is
continuous.

## Proof

Fix $y\in Y$ and an open neighbourhood $U$ of $f(y)$. For every
$z\in f(Y)\setminus U$, choose a closed neighbourhood $S_z$ of $y$
missing $f^{-1}(\{z\})$. This uses regularity and closedness of
the fibre, since uniqueness of limits implies $T_1$. Each $S_z$
is compact so $f(S_z)$ is [closed](countable-closed-test-compact-images.md).
The complements of these images cover $f(Y)\setminus U$, which
is compact. Intersecting the closed neighbourhoods corresponding
to a finite subcover gives a neighbourhood of $y$ mapping into $U$. $\blacksquare$
