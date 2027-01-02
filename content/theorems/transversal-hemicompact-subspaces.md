---
name: 'Compact tests for the dichotomies in hemicompact spaces'
kind: general
concerns:
  properties: [hemicompact, compact, full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.hemicompact
---
## Statement

In a [hemicompact](../properties/hemicompact.md) space the compact
subspaces [cover convergence on countable sets](transversal-full-subspaces.md).

## Proof

Let $(K_n)$ be a sequence of compact subspaces cofinal under inclusion
among compact sets. For $x\in D$ with $D$ countable, list those $K_n$
containing $x$, repeating them if necessary. For each $A\subseteq D$
converging to $x$, the set $A\cup\{x\}$ is compact. Indeed, any open
set containing $x$ leaves only finitely many points to cover. Thus
some member of the list contains $A\cup\{x\}$. $\blacksquare$
