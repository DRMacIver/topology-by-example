---
name: Cardinality of countable blade fans
kind: transfer
operator: countable-blade-fan
clauses:
  - [~arg1.cardinality-at-most-2-to-c, result.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
  - [~arg1.cardinality-at-most-c, result.cardinality-c]
  - [~result.cardinality-c, arg1.cardinality-at-most-c]
  - [~result.cardinality-less-than-c]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.BladeFan.mk_le_iff
lean_proof: "⟨(TopologyByExample.BladeFan.mk_le_iff (X := X) (k := some false) (Cardinal.cantor _).le).2, (TopologyByExample.BladeFan.mk_le_iff (X := X) (k := some false) (Cardinal.cantor _).le).1, (TopologyByExample.BladeFan.mk_eq_continuum_iff (X := X) (k := some false)).2, (TopologyByExample.BladeFan.mk_eq_continuum_iff (X := X) (k := some false)).1, (TopologyByExample.BladeFan.continuum_le_mk (X := X) (k := some false)).not_gt⟩"
---
## Statement

Let $X$ be a nonempty space. The [countable blade fan](../operators/countable-blade-fan.md) $\Phi_{1}(X)$ has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md) if and only if $X$ does, and it has [cardinality $\mathfrak c$](../properties/cardinality-c.md) if and only if $X$ has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md). Its [cardinality is not less than $\mathfrak c$](../properties/cardinality-less-than-c.md).

## Proof

The set of points of $\Phi_{1}(X)$ other than the apex is $X\times C\times(0,1]$. The sets $C$ and $(0,1]$ have cardinality $\mathfrak c$. So the cardinality of $\Phi_{1}(X)$ is the larger one of $|X|$ and $\mathfrak c$. $\blacksquare$
