---
name: Commuting homeomorphisms in the indiscrete double
kind: transfer
operator: indiscrete-double
clauses:
  - [~result.abelian-homeomorphism-group, arg1.rigid]
  - [~arg1.rigid, result.abelian-homeomorphism-group]
status: lean
lean: TopologyByExample.IndiscreteDouble.abelian_rigid
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md) of $X$ has an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
if and only if $X$ is [rigid](../properties/rigid.md).

## Proof

For each $x$ the transposition of the points over $x$ is a homeomorphism,
since every open set contains both or neither. A homeomorphism $f$ of $X$
acting in the first coordinate conjugates this transposition to the one
over $f(x)$. If all homeomorphisms commute, $f(x)=x$ for each $x$.

Conversely suppose $X$ is rigid. Then $X$ is
[$T_0$](rigid-implies-t0.md), so its points index precisely the
classes of indistinguishable points in the double. Every homeomorphism
of the double induces one on $X$, by restricting to a section and
projecting, with inverse obtained from the inverse homeomorphism.
Hence it preserves each two-point fibre. On each such fibre any two
permutations commute, so the homeomorphisms commute. $\blacksquare$
