---
name: Finite orbit counts pass to the Alexandroff duplicate
kind: transfer
operator: alexandroff-duplicate
rule: all-implies
property: finitely-many-orbits
status: lean
lean: TopologyByExample.AlexandroffDuplicate.finiteOrbits
---
## Statement

If $X$ has [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md),
then so does its [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$.

## Proof

Each homeomorphism $h$ of $X$ acts by $i(x)\mapsto i(h(x))$ and
$o(x)\mapsto o(h(x))$. This permutes the generating open sets, since
it carries each outer singleton to an outer singleton and $p^{-1}(U)$
to $p^{-1}(h[U])$.

Given a finite set $S$ meeting all orbits in $X$, the two copies
$i[S]\cup o[S]$ therefore meet all orbits in $D(X)$. $\blacksquare$
