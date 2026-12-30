---
name: 'An embedded $\omega_1$ cannot contract in a completely normal Hausdorff space'
kind: general
concerns:
  properties: [t2, completely-normal, contractible]
status: lean
lean: TopologyByExample.OrdinalContraction.omegaOne
---
## Statement

An embedding of the [first uncountable ordinal](../spaces/omega-one/index.md)
into a [completely normal](../properties/completely-normal.md)
[Hausdorff](../properties/t2.md) space $Y$ cannot be homotopic to a
constant map. In particular, a [contractible](../properties/contractible.md)
such $Y$ contains no copy of $\omega_1$.

## Proof

The initial segments $[0,\alpha]$ for $\alpha<\omega_1$ are
[compact](../properties/compact.md) in the order topology. Each is
open since it is $[0,\alpha+1)$. Their increasing union is $\omega_1$
and every segment is proper. The
[compact section obstruction](compact-sections-prevent-nullhomotopic-embedding.md)
applies. A contraction of $Y$ would deform every embedding to a constant
by restriction. $\blacksquare$
