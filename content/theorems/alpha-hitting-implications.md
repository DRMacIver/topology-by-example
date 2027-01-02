---
name: 'The assertions from the string iteration separate two universal implications between $\alpha$-properties'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2]
status: lean
lean: TopologyByExample.Alpha.StringPrinciples.implications
---
## Statement

Assume the [five assertions from the string iteration](alpha-hitting-strings.md)
on small splitting and hitting subfamilies, the continuum, the
bounding number and the covering number for category.

Every [$\alpha_{1.5}$](../properties/alpha-1-5.md) space has
[$\alpha_1$](../properties/alpha-1.md), and some
[$\alpha_2$](../properties/alpha-2.md) space fails $\alpha_1$.

## Proof

[Separating the two hitting assertions](alpha-hitting-strings.md)
gives a hitting subfamily of size below $\mathfrak b$ for every
nonmeagre family, and gives an $\omega$-hitting family of infinite
sets with no such subfamily.

The positive conclusion gives
[$\alpha_{1.5}\Rightarrow\alpha_1$](alpha-hitting-half.md) at
every point. The same five assumptions give
$\mathfrak b=\mathfrak c$, so by the
[hitting criterion for $\alpha_2\Rightarrow\alpha_1$](alpha-hitting-two.md)
the negative conclusion rules out that universal implication.
$\blacksquare$

The failure has a [countable witness](alpha-hitting-example.md).
Together the two conclusions give
[exactly ten joint profiles](alpha-hitting-ten.md).
