---
name: "Weight under local second countability"
kind: general
concerns: {properties: [locally-second-countable, second-countable, lindelof]}
status: lean
lean: TopologyByExample.Cardinals.weight_le_of_locallySecondCountable
---
## Statement

If $X$ is [locally second countable](../properties/locally-second-countable.md), then its weight is at most its Lindelöf degree.
With both cardinals taken to be at least $\aleph_0$, the inequality is $w(X)\leq L(X)$.

## Proof

For each point choose a second countable neighbourhood. Its interior
is open in $X$ and still second countable. Keep at most $L(X)$ of these
interiors covering $X$. A base for any one of them consists of open
sets of $X$. The union of the chosen countable bases gives a base for
$X$ of size at most $L(X)$. $\blacksquare$
