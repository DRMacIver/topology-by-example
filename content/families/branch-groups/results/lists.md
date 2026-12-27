---
name: 'Uniform separation by prefixes'
order: 12
status: lean
lean: TopologyByExample.ThinBranch.listed_iff
---
## Statement

The family $B$ admits lists if and only if it can be covered by
countably many families $A_j$ of branches, each with a length
$k_j$ at which distinct branches of $A_j$ have distinct prefixes.

## Proof

*From uniform separation to lists.* At each node $t$ list, for
each $j$ with $k_j$ equal to the length of $t$, the unique member
of $A_j$ with prefix $t$ if there is one.

*From lists to uniform separation.* Index the entries at each
node by natural numbers. Group the branches according to a
witnessing prefix length and a position on its list. In each
group the prefix of that length determines the branch. $\blacksquare$
