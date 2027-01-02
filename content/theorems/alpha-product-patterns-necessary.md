---
name: 'Multiplicities and the size bound for products with an $\alpha$-property'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, indiscrete]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.Arity.pattern_of_products
---
## Statement

Fix a property $P$ among [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md) and
[$\alpha_4$](../properties/alpha-4.md).
Let $(X_v)_{v\in V}$ be a family of nonempty spaces with $P$, none
[indiscrete](../properties/indiscrete.md). A *list* is a map
$f:J\to V$ from an arbitrary set. Its *multiplicity* at $v$ is
$m_f(v)=|\{j\in J:f(j)=v\}|$.

Suppose a condition $Q$ on lists holds for $f:J\to V$ exactly when
$\prod_{j\in J}X_{f(j)}$ has $P$. Then $Q$ satisfies all three rules.

1. $Q$ holds for the list consisting of $v$ alone, for every $v\in V$.
2. If $m_f(v)\le m_g(v)$ for every $v\in V$ and $Q$ holds for $g$,
   then $Q$ holds for $f$.
3. If $Q$ holds for $f:J\to V$, then $|J|<\mathfrak c$.

## Proof

*One factor.* A product with a single factor is homeomorphic to
that factor, which has $P$.

*Decreasing multiplicities.* Suppose $f:I\to V$ and $g:J\to V$
satisfy the inequalities in the second rule. For each $v$ choose
an injection from $f^{-1}[\{v\}]$ into $g^{-1}[\{v\}]$.
Together they give an injection $e:I\to J$ with $g\circ e=f$.
Place the $i$th coordinate in position $e(i)$ and use fixed points
of the nonempty factors in all unused positions. This embeds the
first product in the second since the inverse on the image is given
by coordinate projections. Now use
[heredity of the five properties](alpha-properties-hereditary.md).

*Size.* Each possible $P$ gives $\alpha_4$ by the implications
[$\alpha_1\Rightarrow\alpha_{1.5}$](alpha-1-implies-alpha-1-5.md),
[$\alpha_{1.5}\Rightarrow\alpha_2$](alpha-1-5-implies-alpha-2.md),
[$\alpha_2\Rightarrow\alpha_3$](alpha-2-implies-alpha-3.md) and
[$\alpha_3\Rightarrow\alpha_4$](alpha-3-implies-alpha-4.md).
The product is nonempty and no factor is indiscrete. Thus the
[product bound](alpha-1-product-bound.md) gives $|J|<\mathfrak b$
and [$\mathfrak b\le\mathfrak c$](bounding-number-bounds.md).
$\blacksquare$
