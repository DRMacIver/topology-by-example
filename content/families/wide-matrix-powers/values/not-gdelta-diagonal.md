---
property: gdelta-diagonal
value: false
when: [nonempty, variations]
status: lean
lean: TopologyByExample.PowerRows.variation_not_diagonal
lean_proof: "TopologyByExample.PowerRows.variation_not_diagonal m A h_variations"
---
A $G_\delta$ diagonal would restrict to one on the constant tuples,
which form a copy of $X_M$. For each open set in the countable
intersection defining that diagonal, cover $X_M$ by cylinders whose
squares lie in the open set. By
[Lindelöfness](../../../spaces/wide-lindelof/hereditarily-lindelof.md)
retain countably many cylinders in each cover. Two rows agreeing on
all the columns used would lie together in a cylinder of every cover,
so the two rows would be equal.
But outside any countable set of columns there is another column, and
[two rows can differ there](../results/flip.md) while agreeing on the
countable set. $\blacksquare$
