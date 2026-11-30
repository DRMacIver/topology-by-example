---
value: true
status: lean
lean: TopologyByExample.OpcRationals.seqCompactSpace
references:
  - {source: steen-seebach-2e, locator: "Example 35, item 6, p. 63", note: "sequential compactness"}
---
Let $(v_k)$ be a sequence in $X^*$. If $v_k \to \infty$, there is nothing to
prove. Otherwise some neighbourhood of $\infty$ omits infinitely many terms.
That neighbourhood contains a set $\{\infty\} \cup (\mathbb{Q} \setminus K)$
with $K \subseteq \mathbb{Q}$ compact, so infinitely many terms lie in $K$, and
they form a subsequence $(v_{k_j})$ of points of $K$. A compact subset of a
metric space is sequentially compact, so a further subsequence converges in
$K$ to a point $q$. It converges to $q$ in $X^*$ too, since $\mathbb{Q}$ carries
its own topology as a subspace of $X^*$. $\blacksquare$

The space is nevertheless [not first countable](first-countable.md).
