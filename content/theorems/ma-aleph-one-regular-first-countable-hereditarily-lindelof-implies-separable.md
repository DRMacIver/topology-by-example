---
name: 'Under $\mathsf{MA}(\aleph_1)$, regular first-countable hereditarily Lindelöf spaces are separable'
kind: implication
hypotheses: [regular, first-countable, hereditarily-lindelof]
conclusion: separable
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.Szentmiklossy.separableSpace_of_martinsAxiom
lean_proof: "TopologyByExample.Szentmiklossy.separableSpace_of_martinsAxiom a1"
---
## Statement

Assume [Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md). Every [regular](../properties/regular.md) [first-countable](../properties/first-countable.md) [hereditarily Lindelöf](../properties/hereditarily-lindelof.md) space is [separable](../properties/separable.md).

## Proof

Suppose that such a space $X$ is not separable. Recursively choose $x_\alpha$ for $\alpha<\omega_1$ outside the closure of $\{x_\beta:\beta<\alpha\}$. These points are distinct. By regularity take an open $V_\alpha\ni x_\alpha$ whose closure contains no $x_\beta$ with $\beta<\alpha$. Let $P$ be the set of finite $p\subseteq\omega_1$ such that $x_\beta\notin V_\alpha$ for all $\alpha<\beta$ in $p$, where larger sets are stronger conditions. Every singleton belongs to $P$.

*$P$ satisfies the countable chain condition.* Suppose that $P$ has an uncountable antichain. By the [$\Delta$-system lemma](finite-delta-system.md) and thinning, it has distinct members $p_\xi=\Delta\cup q_\xi$ for $\xi<\omega_1$, where the sets $q_\xi$ are disjoint from $\Delta$, all have the same size $n$, and every member of $q_\xi$ is less than every member of $q_\zeta$ whenever $\xi<\zeta$. Here $n\ge1$. Let $b_1(\zeta)<\dots<b_n(\zeta)$ be the members of $q_\zeta$.

We construct uncountable sets $\omega_1=A_0\supseteq\dots\supseteq A_n$ and $\omega_1=B_0\supseteq\dots\supseteq B_n$ such that
$$
x_{b_k(\zeta)}\notin\overline{V_a}\qquad\text{for }\xi\in A_k,\ a\in q_\xi,\ \zeta\in B_k .
$$
Suppose that $A_{k-1}$ and $B_{k-1}$ are given. The set $Z=\{x_{b_k(\zeta)}:\zeta\in B_{k-1}\}$ is uncountable. Since it is Lindelöf, some $z=x_{b_k(\zeta_0)}$ in $Z$ has only neighbourhoods that meet $Z$ in an uncountable set. For $\xi\in A_{k-1}$ with $\xi>\zeta_0$ every $a\in q_\xi$ exceeds $b_k(\zeta_0)$, so $z$ is outside the closed set $K_\xi=\bigcup_{a\in q_\xi}\overline{V_a}$. Let $(W_m)$ be a countable neighbourhood base at $z$. Some single $W_m$ is disjoint from $K_\xi$ for uncountably many of these $\xi$. Let $A_k$ be the set of these $\xi$, and let $B_k$ be the set of $\zeta\in B_{k-1}$ with $x_{b_k(\zeta)}\in W_m$. Both are uncountable.

Take $\xi\in A_n$ and $\zeta\in B_n$ with $\xi<\zeta$. Then $x_b\notin V_a$ for all $a\in q_\xi$ and $b\in q_\zeta$. Any other pair of members of $p_\xi\cup p_\zeta$ lies in $p_\xi$ or in $p_\zeta$. Hence $p_\xi\cup p_\zeta\in P$, contradicting that $p_\xi$ and $p_\zeta$ are incompatible.

*An uncountable set with all finite subsets in $P$.* Call a condition *bad* if it is compatible with $\{\alpha\}$ for only countably many $\alpha$. Suppose that every condition has a bad extension. An antichain of bad conditions that is maximal among such antichains is then a maximal antichain in $P$. It is countable, so some $\{\alpha\}$ is incompatible with all its members, a contradiction. Hence there is a condition $q$ with no bad extension. The conditions extending $q$ also form a partial order with the countable chain condition. For each $\gamma<\omega_1$ the extensions of $q$ that contain some $\alpha\ge\gamma$ are dense in it. By Martin’s axiom there is a filter $G$ meeting these $\aleph_1$ dense sets. The union $D$ of the members of $G$ is uncountable, and every finite subset of $D$ is contained in a member of $G$ and so belongs to $P$.

For $\alpha\in D$ and $\beta\in D\setminus\{\alpha\}$ we have $x_\beta\notin V_\alpha$, by the choice of $V_\alpha$ if $\beta<\alpha$ and by the definition of $P$ if $\beta>\alpha$. Thus $\{x_\alpha:\alpha\in D\}$ is an uncountable discrete subspace of $X$. It is not Lindelöf, a contradiction. $\blacksquare$
