---
name: Ultraconnected Lindelöf spaces are ω-Lindelöf
kind: implication
hypotheses: [ultraconnected, lindelof]
conclusion: omega-lindelof
status: lean
lean: TopologyByExample.SelectionPrinciples.omegaLindelof_of_ultraconnected
lean_proof: TopologyByExample.SelectionPrinciples.omegaLindelof_of_ultraconnected h1 h2
---
## Statement

Every [ultraconnected](../properties/ultraconnected.md)
[Lindelöf](../properties/lindelof.md) space is [ω-Lindelöf](../properties/omega-lindelof.md).

## Proof

Suppose $X$ admits an $\omega$-cover. In particular $X$ is nonempty.
Each finite set $F\subseteq X$ has a common specialization $z$, meaning that
$z\in\overline{\{x\}}$ for every $x\in F$. Indeed, finite intersections
of nonempty closed sets are nonempty by induction from ultraconnectedness.

Take a countable subfamily covering $X$. For any finite $F$, any member
covering its common specialization $z$ contains all of $F$ by openness.
Thus the countable subfamily is an $\omega$-cover. $\blacksquare$
