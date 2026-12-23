---
property: second-category
when: [one-label]
value: true
status: lean
lean: TopologyByExample.LayeredPairing.not_isMeagre_univ
lean_proof: "TopologyByExample.LayeredPairing.not_isMeagre_univ R"
---
As there is only one label, the layered topology is the topology of $X$. Suppose that the space is the union of nowhere dense sets $N_0,N_1,\dots$. Let $V_0=X$. If $V_n$ is a nonempty open subset of $X$, then $V_n^*$ is nonempty, and it contains an orbit $\{x,\sigma(x)\}$ that is not in the closure of $N_n$. There is an open set $U\subseteq X$ with $x,\sigma(x)\in U$ such that $U^*$ is disjoint from $N_n$. By regularity there is an open set $V_{n+1}\ni x$ whose closure is contained in $U\cap V_n$. Then $V_{n+1}^*$ is disjoint from $N_n$.

By the second property of a layered pairing we can choose different points $a_n$ with $a_n,\sigma(a_n)\in V_n$. By the first property there is a point $z$ such that $a$ converges to $z$ and $\sigma\circ a$ converges to $\sigma(z)$ along a free ultrafilter. For every $n$ all but finitely many terms of both sequences belong to $V_{n+1}$. So $z$ and $\sigma(z)$ belong to the closure of $V_{n+1}$, which is contained in $V_n$. Hence the orbit of $z$ belongs to $V_{n+1}^*$ for all $n$ and to none of the sets $N_n$, a contradiction. $\blacksquare$
