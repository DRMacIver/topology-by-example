---
name: Every completely quasi-metrizable space is sober
kind: implication
hypotheses: [completely-quasi-metrizable]
conclusion: sober
status: lean
lean: TopologyByExample.CompletelyQuasiMetrizableSpace.sober
references:
  - {source: de-brecht-quasi-polish, locator: "Corollary 39", note: "for quasi-Polish spaces"}
---
## Statement

Every [completely quasi-metrizable](../properties/completely-quasi-metrizable.md) space is [sober](../properties/sober.md).

## Proof

Fix a compatible Smyth-complete quasi-metric and a nonempty irreducible closed set $F$. For every $\varepsilon>0$ there is a point $x\in F$ with $d(y,x)<\varepsilon$ for all $y\in F$. Otherwise, given $x_n\in F$, take $z\in F$ with $d(z,x_n)\ge\varepsilon$. By irreducibility there is an $x_{n+1}\in F$ in both the forward ball of radius $2^{-n}$ about $x_n$ and that of radius $\varepsilon/2$ about $z$. Thus successive forward distances are summable, while $d(x_{n+1},x_n)\ge\varepsilon/2$. This contradicts symmetric convergence of forward Cauchy sequences.

Choose such a point for each $\varepsilon=1/(n+1)$. These points are forward Cauchy, so they have a symmetric limit $p$, which belongs to $F$ by closedness. For every $y\in F$ we get $d(y,p)=0$. Hence $F=\overline{\{p\}}$, and [$T_0$ separation](quasi-metrizable-implies-t0.md) gives uniqueness. $\blacksquare$
