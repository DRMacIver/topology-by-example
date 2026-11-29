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

Every Lindelöf space has [countable extent](../properties/countable-extent.md):
every closed discrete subset is countable, or equivalently, every uncountable
subset has an accumulation point.

## Proof

Let $D$ be a closed discrete subset of a Lindelöf space $X$. For each $d \in D$
choose an open set $U_d$ with $U_d \cap D = \{d\}$. The sets $U_d$, $d \in D$,
together with the open set $X \setminus D$ form an open cover of $X$. Take a
countable subcover. A point $d \in D$ lies in none of the sets $U_{d'}$ with
$d' \ne d$, and not in $X \setminus D$, so $U_d$ is the only member of the cover
containing $d$. Hence every $U_d$ belongs to the subcover, and $D$ is countable.
$\blacksquare$
