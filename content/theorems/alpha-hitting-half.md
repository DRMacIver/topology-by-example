---
name: 'Small hitting subfamilies of nonmeagre families give $\alpha_{1.5}\Rightarrow\alpha_1$'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5]
status: lean
lean: TopologyByExample.Alpha.Selects.one_of_half_of_nonmeagre
---
## Statement

Suppose every [nonmeagre](../glossary/meagre-and-nowhere-dense.md)
family of subsets of $\mathbb N$, viewed via characteristic
functions in Cantor space, has a
[hitting subfamily](alpha-hitting-comparison.md) of size strictly
below the [bounding number](bounding-dominating-splitting-numbers.md)
$\mathfrak b$.

At any point of any space,
[$\alpha_{1.5}$](../properties/alpha-1-5.md) then implies
[$\alpha_1$](../properties/alpha-1.md).

## Proof

If $\alpha_{1.5}$ held and $\alpha_1$ failed at the same point,
the [ideal obstruction](alpha-hitting-obstruction.md) would give
a nonmeagre ideal on $\mathbb N$ with no hitting subfamily of
size below $\mathfrak b$. This contradicts the hypothesis.
$\blacksquare$

Applying the conclusion at every point shows that under the same
hypothesis every $\alpha_{1.5}$ space has $\alpha_1$.

The [Cohen trace hypothesis](../axioms/cohen-row-traces.md)
[gives the implication for spaces](cohen-alpha-1-5-implies-alpha-1.md)
and [rules out the hitting hypothesis](alpha-hitting-pseudo-intersection.md).
The [five assertions from the string iteration](alpha-hitting-strings.md)
give the hitting hypothesis itself.
