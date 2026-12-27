---
name: Selecting an ω-cover after global cocountable coarsening
kind: general
concerns:
  properties: [omega-rothberger]
  operators: [global-cocountable-coarsening]
status: lean
lean: TopologyByExample.CocountableOpens.omegaRothberger
---
## Statement

For every nonempty space $X$ the
[global cocountable coarsening](../operators/global-cocountable-coarsening.md)
is [ω-Rothberger](../properties/omega-rothberger.md).

## Proof

Given a sequence of $\omega$-covers, fix $p\in X$ and partition
the indices into infinitely many infinite blocks $B_0,B_1,\ldots$.
On $B_0$ choose a member containing $p$ at every index. Each has
countable complement. Let $D_0$ be the union of these complements.

After block $B_n$, let $D_n$ be the countable union of the complements
of all sets chosen so far. Assign every finite subset $F\subseteq D_n$
to a separate index in $B_{n+1}$ and choose a member containing
$F\cup\{p\}$. At unused indices choose a member containing $p$.
This keeps all complements countable.

For a finite $A\subseteq X$, all its points in $\bigcup_n D_n$
already belong to a common $D_n$. One choice in $B_{n+1}$ contains
those points. Every choice contains all points outside $\bigcup_n D_n$,
so this choice covers $A$. $\blacksquare$
