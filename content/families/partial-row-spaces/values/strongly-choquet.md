---
property: strongly-choquet
value: true
when: [full, uncountable-cofinality]
status: lean
lean: TopologyByExample.InitialRows.choquet
lean_proof: "by rw [h_full]; exact TopologyByExample.InitialRows.choquet h_uncountable_cofinality"
---
At each move of the [strong Choquet game](../../../properties/strongly-choquet.md),
respond with a window containing the marked point inside the given
neighbourhood. Any two of these windows contain a later marked point,
so their tests agree wherever both prescribe a bit. Together they
specify only countably many bits. Extend this assignment to a full
row and truncate at a length above all tested positions, possible by
uncountable cofinality. This prefix belongs to every response. $\blacksquare$
