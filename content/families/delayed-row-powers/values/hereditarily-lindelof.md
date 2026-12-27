---
property: hereditarily-lindelof
value: true
status: lean
lean: TopologyByExample.DelayedRows.Construction.power
lean_proof: 'TopologyByExample.DelayedRows.Construction.power C J'
---
If a subspace admits an open cover with no countable subcover,
choose for each $\alpha<\omega_1$ a point outside all earlier
chosen members and a member containing it. Around that point
take a basic neighbourhood meeting the subspace only in this
member. It suffices to specify finitely many bits in finitely
many factors.

Thin to an uncountable sequence with the same finite factor set.
By the $\Delta$-system lemma we can further arrange that the
sets of columns meet pairwise in a fixed root. Fix the bits there
and the size of each remaining set, which we list in increasing
order. The [matching result](../results/matching.md) puts a later
point in the basic neighbourhood of an earlier one. This contradicts
the choice of the sequence. $\blacksquare$
