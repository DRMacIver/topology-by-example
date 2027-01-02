---
name: 'A countable $\alpha_2$ space failing $\alpha_{1.5}$ under the assertions from the string iteration'
kind: general
concerns:
  properties: [countable, alpha-1, alpha-1-5, alpha-2]
status: lean
lean: TopologyByExample.Alpha.StringPrinciples.example_two
---
## Statement

Assume the [five assertions from the string iteration](alpha-hitting-strings.md)
on small splitting and hitting subfamilies and cardinal
characteristics. Then some countable space has
[$\alpha_2$](../properties/alpha-2.md) and fails
[$\alpha_{1.5}$](../properties/alpha-1-5.md).

## Proof

The [separation of the hitting assertions](alpha-hitting-strings.md)
gives $\mathfrak b=\mathfrak c$ and an $\omega$-hitting family of
infinite subsets of $\mathbb N$ with no hitting subfamily of size
below $\mathfrak b$. The [graph construction](alpha-hitting-counterexample.md)
gives a countable $\alpha_2$ space failing
[$\alpha_1$](../properties/alpha-1.md). Since under our assumptions
[every $\alpha_{1.5}$ space has $\alpha_1$](alpha-hitting-implications.md),
this space fails $\alpha_{1.5}$. $\blacksquare$
