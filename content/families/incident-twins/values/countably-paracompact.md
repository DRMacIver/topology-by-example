---
property: countably-paracompact
when: [selective]
value: true
status: lean
lean: TopologyByExample.IncidentTwins.Graph.countably_paracompact
lean_proof: 'TopologyByExample.IncidentTwins.Graph.countably_paracompact G h_selective'
---
Let closed sets $F_n$ decrease to the empty set. On $K$ take a
[countable clopen refinement](../../isolated-twin-deletions/results/refinement.md)
$W_0,W_1,\ldots$ of the cover by $K\setminus F_n$. Let $T_n$
be the complement in $K$ of the union of those $W_i$ with
$i\le n$ that miss $F_n$. This clopen set contains $F_n\cap K$.
Every point of $K$ belongs to some $W_i$ missing some $F_j$, so
it lies outside $T_{\max(i,j)}$.

By the [common limit bound](../results/common.md),
[lift](../results/lifting.md) $T_n$ to a clopen set $V_n$ in
$X$ containing $F_n$ and missing every vertex outside $F_n$
whose level is less than $n$. The vertices to be avoided form
a [closed set](../results/bounded.md). Every vertex is eventually
excluded, so $\bigcap_n\overline{V_n}=\varnothing$.
Apply [Ishikawa's criterion](../../../theorems/countably-paracompact-closed-sequence-criterion.md). $\blacksquare$
