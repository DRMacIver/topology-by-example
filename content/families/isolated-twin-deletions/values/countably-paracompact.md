---
property: countably-paracompact
when: [selective]
value: true
status: lean
lean: TopologyByExample.IsolatedTwins.Data.countably_paracompact
lean_proof: 'TopologyByExample.IsolatedTwins.Data.countably_paracompact D h_selective'
---
For closed sets $F_n$ decreasing to the empty set, enumerate a
[countable clopen refinement](../results/refinement.md) of the
cover by their complements as $W_0,W_1,\ldots$. Let $V_n$ be
the complement of the union of the $W_i$ with $i\leq n$ that
miss $F_n$. This clopen set contains $F_n$.

Every point lies in some $W_i$ missing some $F_j$, so is
excluded from $V_{\max(i,j)}$. The closures of the $V_n$ thus
have empty intersection. Apply
[Ishikawa’s criterion](../../../theorems/countably-paracompact-closed-sequence-criterion.md). $\blacksquare$
