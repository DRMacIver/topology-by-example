---
value: false
status: lean
lean: TopologyByExample.RigidSplit.Punctured.not_cdh
---
By the first property of the [rigid subgroup](../cantor-group-with-rigid-subgroup-doubled/results/rigid-subgroup.md) every nonempty open subset of $X$ contains an element of $G\setminus\{0\}$. So there is a countable dense set $K\subseteq X$ with $K\subseteq G\setminus\{0\}$. Put
$$
D=\{t^0:t\in K\},\qquad D'=\{t^0:t\in K\}\cup\{t^1:t\in K\}.
$$
These are countable subsets of $S\setminus\{b\}$. They are dense, because every nonempty open set contains a [cylinder](../cantor-group-with-rigid-subgroup-doubled/results/convergent-sets.md).

Suppose that a homeomorphism $h$ of $S\setminus\{b\}$ maps $D$ onto $D'$. Let $C=\{q\in S:\pi(q)_0=1\}$. This set is open and closed in $S$ and does not contain $b$. By the theorem on [translations](../cantor-group-with-rigid-subgroup-doubled/results/translation.md), applied to the restriction of $h$ to $C$, there are a cylinder $E\subseteq C$ and an $a\in X$ with $\pi(h(q))=\pi(q)+a$ for all $q\in E$.
Choose $t\in K\cap\pi(E)$. Then $t^0,t^1\in E$, and $h(t^0)$ and $h(t^1)$ lie over the same element of $X$. Since $t^0\in D$, we have $h(t^0)\in D'$. The set $D'$ contains all points over $\pi(h(t^0))$, so $h(t^1)\in D'=h(D)$. Hence $t^1\in D$, a contradiction. $\blacksquare$
