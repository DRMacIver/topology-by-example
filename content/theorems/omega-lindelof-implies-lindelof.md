---
name: A space that is ω-Lindelöf is Lindelöf
kind: implication
hypotheses:
- omega-lindelof
conclusion: lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.k2_2
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k2_2 _ _ h1 hn)
---
## Statement

If a space $X$ [is ω-Lindelöf](../properties/omega-lindelof.md), then $X$ [is Lindelöf](../properties/lindelof.md).

## Proof

Let $\mathcal U$ be an open cover of $X$ with no finite subcover.
The finite unions of its members are proper open sets. They form an
$\omega$-cover, since for any finite set one can take the union of one
cover member per point.

By the $\omega$-Lindelöf property, countably many of these unions form
an $\omega$-cover and hence cover $X$. For each such union take finitely
many members of $\mathcal U$ whose union it is. Together they give a
countable subcover. A cover with a finite subcover already has a
countable one. $\blacksquare$
