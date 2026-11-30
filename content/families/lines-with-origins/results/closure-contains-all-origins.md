---
name: The closure of a neighbourhood of an origin contains every origin
status: lean
lean: TopologyByExample.LineWithOrigins.origin_mem_closure
order: 2
---
## Statement

Let $U$ be a neighbourhood of an origin $0_i$. Then every origin $0_j$ lies in the closure of
$U$.

## Proof

Every neighbourhood of $0_j$ meets $U$, since
[neighbourhoods of two origins meet](neighbourhoods-of-origins-meet.md). $\blacksquare$
