---
name: 'Rothberger images have outer measure zero'
kind: general
concerns:
  properties: [rothberger, projectively-rothberger]
status: lean
lean: TopologyByExample.BooleanSierpinski.null_image
---
## Statement

Let $X$ be [Rothberger](../properties/rothberger.md) and $f:X\to Y$
continuous. For any outer regular measure $\mu$ on $Y$ vanishing
on singletons, $\mu^*(f[X])=0$.

## Proof

Given $\varepsilon>0$, choose positive $\varepsilon_n$ with
$\sum_n\varepsilon_n<\varepsilon$. For each $n$, outer regularity
gives every $y\in Y$ an open neighbourhood of outer measure less
than $\varepsilon_n$. The inverse images form an open cover.
Choose one member of each cover so that the choices cover $X$.
Then the corresponding open sets cover $f[X]$ with total outer
measure less than $\varepsilon$. $\blacksquare$
