---
value: false
status: lean
lean: TopologyByExample.TailFan.not_weightAtMostContinuum
lean_proof: TopologyByExample.TailFan.not_weightAtMostContinuum (TopologyByExample.TailFan.exists_dominating required_pos_ch).choose
---
## Proof

Given a proposed basis of cardinality at most $\mathfrak c$, assign a
different column to each basic neighbourhood of the tip. For each such
neighbourhood choose one of its leaves in the assigned column. Omit
all these leaves. The tip with all the remaining leaves is open, since
at most one leaf has been removed from each column. It contains none of the proposed basic neighbourhoods. $\blacksquare$
