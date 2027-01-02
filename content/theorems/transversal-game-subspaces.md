---
name: 'Relatively compact sets suffice in the $k$-Menger game'
kind: general
concerns:
  properties: [strategically-k-menger, full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.strategic
---
## Statement

In a [strategically $k$-Menger](../properties/strategically-k-menger.md)
space, the sets [relatively compact in the cover sense](transversal-game-traces.md)
[cover convergence on countable sets](transversal-full-subspaces.md).

## Proof

Given $x\in D$ with $D$ countable, use the [compact trace lemma](transversal-game-traces.md)
to find sets $V_n$ for $D$. Keep only those containing $x$,
repeating them as necessary. This list is nonempty by taking the
trace of $\{x\}$.

For each $A\subseteq D$ converging to $x$, the set $A\cup\{x\}$
is compact. A member of any open cover containing $x$ covers all
but finitely many points of $A$. Hence some retained $V_n$ contains
the entire set $A\cup\{x\}$. $\blacksquare$
