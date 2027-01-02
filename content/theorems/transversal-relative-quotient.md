---
name: 'First countability on relatively compact sets via the Kolmogorov quotient'
kind: general
concerns:
  properties: [countable-closed-pseudocharacter, first-countable]
  operators: [kolmogorov-quotient]
status: lean
lean: TopologyByExample.Alpha.Transversal.first_relative_quotient
---
## Statement

Suppose the [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
of $X$ has [countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md).
Then every subset of $X$ that is
[relatively compact in the cover sense](transversal-game-traces.md)
is [first countable](../properties/first-countable.md).

## Proof

Write $q$ for the quotient map. If $V$ is relatively compact in
$X$, then $q[V]$ is relatively compact in the quotient. Indeed,
pull back any open cover of the quotient to $X$ and choose finitely
many members covering $V$.

Now $q[V]$ is [first countable](transversal-relative-bases.md).
Every open set of $X$ is a union of indistinguishability classes,
so every relatively open subset of $V$ is the inverse image of
a relatively open subset of $q[V]$ under the restriction of $q$.
Consequently a countable local base at $q(x)$ in $q[V]$ pulls back
to a countable local base at $x$ in $V$. $\blacksquare$
