---
value: false
status: lean
lean: TopologyByExample.BranchHedgehog.not_alpha_two
---
## Proof

Write $t_w$ for the tip of arm $w$. At each finite word $w$
take the sequence of tips $t_{w^\frown j}$ for $j\in\mathbb N$.
It consists of distinct points converging to $o$. Each $p_v$
is nonzero on at most one term. The same holds for each $q_h$,
since all words in the sequence have the same length.

If $\alpha_2$ held, the
[convergent branch criterion](../../theorems/alpha-two-convergent-branch.md)
would give a branch $h$ for which the sequence of tips
$t_{h\restriction (n+1)}$ converges to $o$. But $q_h$ equals
one on all these tips and zero at $o$. $\blacksquare$
