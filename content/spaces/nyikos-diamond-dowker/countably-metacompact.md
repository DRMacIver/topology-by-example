---
value: false
status: lean
lean: TopologyByExample.NyikosDowker.physical_not_countablyMetacompactSpace
lean_proof: 'by exact TopologyByExample.NyikosDowker.physical_not_countablyMetacompactSpace _ _'
references:
- {source: nyikos-1999-dowker, locator: "Section 1, pp. 264–271"}
---
## Proof

The increasing open sets $H_n$ cover $X$.
Every closed set $F\subseteq H_n$ is countable. Otherwise some horizontal
intersection of $F$ would be uncountable, and the
[closure property](results/ladder-closure.md) would put a point of height at least
$n$ in $F$.

Countable metacompactness would give closed sets $F_n\subseteq H_n$ whose union
is $X$, by the [decreasing-closed-set criterion](../../theorems/countably-metacompact-decreasing-closed-sets.md).
This would make $X$ countable, contradicting $|X|=\aleph_1$. $\blacksquare$
