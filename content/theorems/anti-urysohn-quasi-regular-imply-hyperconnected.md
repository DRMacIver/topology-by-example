---
name: "Quasi-regular anti-Urysohn spaces are hyperconnected"
kind: implication
hypotheses: [anti-urysohn, quasi-regular]
conclusion: hyperconnected
status: lean
lean: TopologyByExample.AntiUrysohnSpace.hyperconnected
---
## Statement

Every [quasi-regular](../properties/quasi-regular.md) [anti-Urysohn](../properties/anti-urysohn.md) space is [hyperconnected](../properties/hyperconnected.md).

## Proof

Given nonempty open sets $U,V$, choose nonempty open sets $A,B$
with $\overline A\subseteq U$ and $\overline B\subseteq V$ by quasi-regularity.
A point common to the two closures belongs to $U\cap V$. $\blacksquare$
