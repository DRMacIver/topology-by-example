---
name: Lindelöf spaces have countable extent
kind: implication
hypotheses: [lindelof]
conclusion: countable-extent
axioms: []
status: lean
lean: TopologyByExample.countableExtent_of_lindelofSpace
cross_ids:
  pi-base: [T000562]
---
## Statement

In a Lindelöf space every closed discrete subset is countable; equivalently,
every uncountable subset has an accumulation point.

## Proof

Let $D$ be a closed discrete subset of a Lindelöf space $X$. For each $d \in D$
choose an open set $U_d$ with $U_d \cap D = \{d\}$. The sets $U_d$, $d \in D$,
together with the open set $X \setminus D$, cover $X$. Take a countable
subcover. Each $d \in D$ lies in no member of the cover other than $U_d$, so
every $U_d$ belongs to the subcover, and $D$ is countable. $\blacksquare$
