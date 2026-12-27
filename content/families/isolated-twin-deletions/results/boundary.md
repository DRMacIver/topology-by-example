---
name: 'Uncountably many missing upper limits'
order: 17
status: lean
lean: TopologyByExample.IsolatedTwins.after_boundary
---
## Statement

In the [original system](lower.md), if $A$ consists of reserved
codes, then $\overline K\setminus K$ is uncountable.

## Proof

Choose a countable dense subset of the reserve in its relative
Cantor topology. Use its lower points as a list $E$. For each
$t\in C$ take the request in which every row lists $E$ and all
auxiliary labels are $t$. The target contains every reserved
code, so this request receives a fresh centre. Distinct labels
$t$ give distinct requests, hence distinct centre codes.

At each centre the upper twin is the limit of children in $E$,
so it belongs to $\overline K$. No centre code is reserved.
Thus none of these upper limits belongs to $K$. $\blacksquare$
