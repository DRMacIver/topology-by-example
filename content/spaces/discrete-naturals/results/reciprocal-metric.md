---
name: Complete and incomplete metrics with the same discrete topology
status: lean
lean: TopologyByExample.BookIllustrations.reciprocal_metric
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 10, p. 61'}
---
## Statement

On $\mathbb{N}$, the formula
$$\delta(n, m) = \left|\frac{1}{n+1} - \frac{1}{m+1}\right|
= \frac{|n - m|}{(n+1)(m+1)}$$
defines an incomplete metric inducing the discrete topology, for which the sequence
$n \mapsto n$ is Cauchy. By contrast, the ordinary metric $d(n, m) = |n - m|$ on $\mathbb{N}$
is complete.

## Proof

Because the map $n \mapsto 1/(n+1)$ from $\mathbb{N}$ onto
$H = \{1/k : k \ge 1\} \subseteq \mathbb{R}$ is a bijection, pulling back the Euclidean metric
on $H$ along it verifies the metric axioms for $\delta$ (positivity, symmetry, and the
triangle inequality) and yields an isometry between $(\mathbb{N}, \delta)$ and $H$. Since $H$
is [discrete](../../../theorems/reciprocal-sequence-discrete.md), $\delta$ induces the
discrete topology on $\mathbb{N}$. Under this isometry, the sequence $n \mapsto n$ corresponds
to $1, 1/2, 1/3, \dots$, which is
[Cauchy without a cluster point in $H$](reciprocal-cauchy-sequence.md); hence $n \mapsto n$ is
Cauchy for $\delta$ and $\delta$ is incomplete.

For the ordinary metric $d(n, m) = |n - m|$, any two distinct natural numbers lie at distance
at least $1$. Taking $\varepsilon = 1$ in the Cauchy condition therefore shows that every
Cauchy sequence is eventually constant, and hence convergent, so $d$ is complete.
$\blacksquare$
