---
name: 'P-spaces have property $\alpha_1$'
kind: implication
hypotheses: [p-space]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.of_p_space
---
## Statement

P-spaces have property $\alpha_1$.

## Proof

Let $S$ be the union of the countably many convergent sets with common limit $x$. For each point
of $S$ that some neighbourhood of $x$ omits, choose an open neighbourhood omitting it. Their
intersection $V$ is open by the P-space property. The set $S\cap V$ lies in every neighbourhood of
$x$ and contains all but finitely many points of each of the given sets. $\blacksquare$
