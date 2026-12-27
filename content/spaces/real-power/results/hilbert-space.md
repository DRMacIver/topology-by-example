---
name: 'Square-summable sequences in the norm topology'
order: 34
status: lean
lean: TopologyByExample.Banach.l2_homeomorph_realPower
---
## Statement

The space $\ell^2$ of square-summable real sequences with the topology of
the norm $\lVert x\rVert_2=(\sum_{i=0}^\infty x_i^2)^{1/2}$ is homeomorphic
to $\mathbb R^{\mathbb N}$.

## Proof

The coordinate unit vectors are linearly independent. The rational
sequences of finite support form a countable dense set, by truncation
and then approximation on the finitely many remaining coordinates.

For completeness, let $(x^n)$ be Cauchy in the norm. Each coordinate
is Cauchy and has a real limit $x_i$. Given $\varepsilon>0$, choose $N$
such that $\lVert x^n-x^m\rVert_2<\varepsilon$ for $n,m\ge N$. For
$n\ge N$ let $m$ tend to infinity in each finite initial sum of the
squared coordinate differences. Each limiting sum is at most
$\varepsilon^2$. Hence $x-x^n\in\ell^2$ and
$\lVert x-x^n\rVert_2\le\varepsilon$. Thus $x\in\ell^2$ and $x^n\to x$
in norm. The [Anderson–Kadec theorem](banach-spaces.md) applies.
$\blacksquare$
