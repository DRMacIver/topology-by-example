---
property: fixed-point-property
value: true
when: [full, uncountable-cofinality]
status: lean
lean: TopologyByExample.InitialRows.fixed_full
lean_proof: "by rw [h_full]; exact TopologyByExample.InitialRows.fixed_full h_uncountable_cofinality"
---
Let $f$ be continuous. Write $p\le q$ when $p$ is a prefix of $q$.
As this is the [specialisation order](../results/specialisation.md),
$f$ preserves it. Starting with the empty prefix $p_0$, put
$p_{n+1}=f(p_n)$. Since $p_0\le p_1$, the sequence is increasing.

*The union is a point.* The lengths have a least upper bound $a\in L$
by uncountable cofinality and well-ordering. The union $p$ of the
prefixes has domain $L_{<a}$ and extends to a full row. It is their
least upper bound. Every finite test satisfied by $p$ is eventually
satisfied by the sequence, so $p_n\to p$.

*The union is fixed.* Each $p_{n+1}\le f(p)$, so $p\le f(p)$.
Continuity gives $p_{n+1}\to f(p)$. Every neighbourhood of $f(p)$
therefore contains some $p_{n+1}$, hence also $p$. This gives
$f(p)\le p$, proving equality. $\blacksquare$
