---
name: 'Prescribing independent first failures in powers of $2^{\mathfrak c}$ spaces'
kind: general
concerns:
  properties: [alpha-3, alpha-4, strongly-frechet-urysohn, frechet-urysohn, sequential, countable-strong-fan-tightness, almost-discrete, countable, t2]
  operators: [product, countable-power]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Arity.independent_cutoffs
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Let $|U|\le 2^{\mathfrak c}$. For each $u\in U$ prescribe any cardinal
$2\le\kappa_u\le\mathfrak c$.

There are pairwise nonhomeomorphic countable
[Hausdorff](../properties/t2.md)
[almost discrete](../properties/almost-discrete.md)
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
spaces $X_u$ for $u\in U$, each failing
[$\alpha_3$](../properties/alpha-3.md), with the following properties.
For every $f:J\to U$ write $X_f=\prod_{j\in J}X_{f(j)}$ and
$m_f(u)=|\{j:f(j)=u\}|$.

* $X_f$ has [$\alpha_4$](../properties/alpha-4.md) if and only if
  $|J|<\mathfrak c$ and $m_f(u)<\kappa_u$ for every $u$.
* $X_f$ has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
  if and only if $J$ is countable.
* Each of [sequentiality](../properties/sequential.md), the
  [Fréchet–Urysohn property](../properties/frechet-urysohn.md)
  and the strong Fréchet–Urysohn property holds in $X_f$ if and
  only if $J$ is countable and $m_f(u)<\kappa_u$ for every $u$.

## Proof

For each $u$ take a family with just one member having
[first failure of $\alpha_4$ at $\kappa_u$](alpha-4-powers-cutoff.md).
Its product criterion admits the
[description by common answers](alpha-4-arbitrary-families.md).
Combine all these families by the
[independent families theorem](alpha-4-independent-families.md).
For each $u$ the corresponding subproduct is a power with exponent
$m_f(u)$. This gives precisely the three criteria. Since the whole
pattern is now realised by countable spaces, it too admits a
description by common answers. The bound on $|U|$ lets us realise it
[with pairwise nonhomeomorphic factors](alpha-4-distinct-factors.md).
$\blacksquare$
