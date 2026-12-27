---
name: Spaces below the covering number of the meagre ideal are projectively Rothberger
kind: general
concerns: {properties: [projectively-rothberger]}
status: lean
lean: TopologyByExample.ProjectivelyRothberger.of_small
---
## Statement

If $X$ has cardinality less than the [covering number of the meagre ideal](../axioms/meagre-covering-aleph-one.md)
$\operatorname{cov}(\mathcal M)$, it is [projectively Rothberger](../properties/projectively-rothberger.md).

## Proof

Let $Y$ be a separable metrizable continuous image of $X$. For a
sequence of open covers of $Y$, take countable subcovers and list their
members as $U_{n,k}$ for $k\in\mathbb N$, repeating sets as necessary.
For each $y$ choose $f_y(n)$ with $y\in U_{n,f_y(n)}$. By the
[agreement characterization](meagre-covering-agreement.md) there is
a function $g$ agreeing somewhere with each $f_y$, since
$|Y|<\operatorname{cov}(\mathcal M)$. The sets $U_{n,g(n)}$ cover $Y$. $\blacksquare$
