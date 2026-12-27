---
name: 'Colouring a chain with bounded gaps'
kind: general
concerns:
  properties: [normal, completely-normal]
status: lean
lean: TopologyByExample.GammaTowers.preserves_obstruction
---
## Statement

Let $C$ be a [realisable chain](../families/gamma-towers/index.md)
whose increments admit a [common gap bound](../families/gamma-towers/results/gaps.md).
Pull it back by the indicated labelling of finite words and
apply the [two-colour construction](gamma-tower-colouring.md).
The new chain is realisable. Its space has a nonnormal
successor subspace and fails complete normality.

## Proof

The [labelling](../families/gamma-towers/results/gaps.md)
gives the prefix condition for the colouring construction,
and all the characteristic functions of increments have
infinitely many zeros. Thus the successor subspace is
nonnormal, precluding complete normality by the
[successor test](../families/gamma-towers/results/successor-test.md).

If $\mathfrak t>\aleph_1$, the new chain is automatically
[realisable](../families/gamma-towers/results/realisable.md).
Otherwise $C$ is hitting. The finite-to-one labelling takes
infinite sets to infinite sets, so the inverse images of
the $C_i$ form a hitting chain. Enlarging them by red
prefixes preserves hitting. The realisation criterion
applies again. $\blacksquare$
