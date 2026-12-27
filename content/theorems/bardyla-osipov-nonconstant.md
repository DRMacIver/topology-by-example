---
name: 'A nonconstant continuous map into any space failing T₁'
kind: general
status: lean
lean: TopologyByExample.BardylaOsipov.exists_nonconstant_of_not_t1Space
concerns:
  properties: [t1, indiscrete]
references:
  - {source: bardyla-osipov-2020, locator: "Theorem 4"}
---
## Statement

If $X$ has a nonempty proper open subset $U$ and $R$ is [not T₁](../properties/t1.md), there is a nonconstant continuous map $X\to R$.

## Proof

Choose $z\in R$ with $\{z\}$ not closed and $y\in\overline{\{z\}}\setminus\{z\}$. Every open set containing $y$ also contains $z$. Define $f$ to take the value $z$ on $U$ and $y$ on $X\setminus U$. Both values occur. The inverse image of an open set is $X$ if it contains $y$, $U$ if it contains $z$ alone out of the two points, and empty if it contains neither. Thus $f$ is continuous. $\blacksquare$
