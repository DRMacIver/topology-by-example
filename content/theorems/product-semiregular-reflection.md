---
name: Semiregularity reflected by products
kind: transfer
operator: product
conditions:
- arg1.nonempty
- arg2.nonempty
clauses:
- - ~result.semiregular
  - arg1.semiregular
- - ~result.semiregular
  - arg2.semiregular
status: lean
lean: TopologyByExample.Factors.Product.semiregular
lean_proof: ⟨fun _ ↦ (TopologyByExample.Factors.Product.semiregular (X := X) (Y := Y)).1, fun _ ↦ (TopologyByExample.Factors.Product.semiregular
  (X := X) (Y := Y)).2⟩
---
## Statement

Suppose $X$ and $Y$ are nonempty. If the [product](../operators/product.md) $X\times Y$ is [semiregular](../properties/semiregular.md), then both $X$ and $Y$ are semiregular.

## Proof

Fix $y\in Y$ and an open neighbourhood $S$ of $x\in X$. Take a regular open set $R$ about $(x,y)$ inside $S\times Y$ and an open rectangle $U\times V$ about $(x,y)$ inside $R$. Then $$\operatorname{int}\overline U\times\operatorname{int}\overline V=\operatorname{int}\overline{U\times V}\subseteq\operatorname{int}\overline R=R.$$ Since $y\in\operatorname{int}\overline V$, the regular open set $\operatorname{int}\overline U$ contains $x$ and lies in $S$. Interchanging the factors gives semiregularity of $Y$. $\blacksquare$
