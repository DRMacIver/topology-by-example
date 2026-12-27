---
name: 'Collins–Roscoe spaces are monotonically monolithic'
kind: general
concerns: {properties: [countable-network, van-douwen-d-space]}
status: lean
lean: TopologyByExample.WeakProduct.CollinsRoscoe.monolithic
references:
  - source: qagt-v35n1-p1-tkachuk
    locator: 'Theorems 4.25–4.26 and the following paragraph, p. 15'
---
## Statement

Every [Collins–Roscoe](weak-products-collins-roscoe.md) space is
[monotonically monolithic](monotonically-monolithic-hereditary-d.md).

## Proof

Given Collins–Roscoe families $\mathcal G(y)$, take
$\mathcal N(F)=\bigcup_{y\in F}\mathcal G(y)$ for each finite $F$.
These families are countable. For $x\in\overline A$ and $U$ open
about $x$, the Collins–Roscoe condition supplies a smaller open
neighbourhood $V$ of $x$. Choose $y\in V\cap A$. Then some
$P\in\mathcal G(y)$ satisfies $x\in P\subseteq U$, so $\{y\}$
is already a [finite witness](monotone-monolithicity-finite-witnesses.md). $\blacksquare$
