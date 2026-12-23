---
property: has-countable-dispersion-set
value: false
status: lean
when: [not-separated]
lean: TopologyByExample.MetacompactRefinement.not_hasCountableDispersionSet
lean_proof: "TopologyByExample.MetacompactRefinement.not_hasCountableDispersionSet X h_not_separated"
---
Let $D\subseteq X$ be countable, and let $A=X\setminus D$. The set $A$ is uncountable, and by assumption it is connected in $X$. We show that it is connected in $X_{\mathcal M}$. So $D$ is not a dispersion set.

Suppose that $A$ is the union of disjoint nonempty sets $A_1$ and $A_2$ that are open in $A$ for the topology of $X_{\mathcal M}$. For each $a\in A_i$ there are an open subset $U_a$ of $X$ with $a\in U_a$ and $E_a\in\mathcal M$ with $(U_a\cap A)\setminus E_a\subseteq A_i$. If $a\in A_1$ and $b\in U_a\cap A_2$, then $U_a\cap U_b$ is nonempty and open. Since [countable sets are members of $\mathcal M$](../index.md), it is not contained in $E_a\cup E_b\cup D$. So it contains a point of $A$ that is in $A_1$ and in $A_2$, which is impossible. Hence $U_a\cap A\subseteq A_1$ for all $a\in A_1$, and $A_1$ is open in $A$ for the topology of $X$. The same holds for $A_2$, so $A$ is not connected in $X$, a contradiction. $\blacksquare$
