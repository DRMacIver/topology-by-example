---
name: Toronto spaces on well-orders strictly between the first uncountable cardinal and the continuum
kind: general
concerns: {properties: [toronto, artinian, hereditarily-connected, t0, lindelof, cardinality-aleph-one, cardinality-less-than-c]}
status: lean
lean: TopologyByExample.LowerOrdinal.continuum_intervals
---
## Statement

Consider [Toronto](../properties/toronto.md), [Artinian](../properties/artinian.md),
[hereditarily connected](../properties/hereditarily-connected.md)
[T₀](../properties/t0.md) spaces $X$ with
$\aleph_1<|X|<\mathfrak c$.

* Such a space failing the [Lindelöf property](../properties/lindelof.md)
  exists exactly when [the continuum exceeds $\aleph_2$](../axioms/continuum-above-aleph-two.md).
* Such a Lindelöf space exists exactly when
  [the continuum is at least $\aleph_\omega$](../axioms/continuum-at-least-aleph-omega.md).

## Proof

Apply the [cardinal interval criterion](toronto-artinian-chain-intervals.md)
with $\alpha=1$ and $\lambda=\mathfrak c$. Since $1+\omega=\omega$,
the thresholds are $\aleph_2$ and $\aleph_\omega$. The second strict
inequality can be replaced by a weak one because $\aleph_\omega$ has
countable cofinality whereas $\mathfrak c=2^{\aleph_0}$ has uncountable
cofinality by König's theorem. $\blacksquare$
