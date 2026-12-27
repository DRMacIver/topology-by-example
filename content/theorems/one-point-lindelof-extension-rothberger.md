---
name: 'A winning strategy on each one-point Lindelöf extension'
kind: transfer
operator: one-point-lindelof-extension
clauses:
  - [result.strategically-rothberger]
status: lean
lean: TopologyByExample.LindelofExtension.strategicallyRothberger
---
## Statement

Every [one-point Lindelöf extension](../operators/one-point-lindelof-extension.md)
is [strategically Rothberger](../properties/strategically-rothberger.md).

## Proof

The second player first chooses a member of the given cover containing $\infty$.
Its complement is countable. List the remaining points and cover them in turn
by one member of the current cover. Once all points have been covered, any legal
choice suffices. $\blacksquare$
