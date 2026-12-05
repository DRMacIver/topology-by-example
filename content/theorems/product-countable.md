---
name: A product of two countable spaces is countable
kind: transfer
operator: product
rule: all-implies
property: countable
axioms: []
status: lean
lean: instance
---
## Statement

If $X$ and $Y$ are [countable](../properties/countable.md), then so is
$X \times Y$.

## Proof

Choose injections $f : X \to \mathbb{N}$ and $g : Y \to \mathbb{N}$. The map
$(x, y) \mapsto (f(x), g(y))$ injects $X \times Y$ into
$\mathbb{N} \times \mathbb{N}$, which is countable via the Cantor pairing
bijection $(m, n) \mapsto \frac{1}{2}(m + n)(m + n + 1) + n$, so $X \times Y$
is countable. $\blacksquare$
