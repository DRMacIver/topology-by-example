---
value: true
status: lean
lean: TopologyByExample.CohenCantor.countable_of_pairwiseDisjoint
---
For $p\in P$ choose $n$ such that distinct elements of the domain of $p$ differ among their first $n$ terms. There is then a function
$\varphi\colon\{0,1\}^n\to\{0,1\}$ with $\varphi(d_0,\dots,d_{n-1})=p(d)$ for all $d$ in the domain of $p$. Choose such a pair
$(n,\varphi)$ and call it the code of $p$. If $p$ and $q$ have the same code, then they agree on the intersection of their domains, so
$p\cup q\in P$. There are only countably many codes.

Let $\mathcal B$ be a countable base of $C$ and let $\mathcal S$ be a family of pairwise disjoint nonempty open sets. For each
$S\in\mathcal S$ there are a nonempty $U_S\in\mathcal B$ and $p_S\in P$ with $\{x\in U_S:r(x)\geq p_S\}\subseteq S$. Suppose that $S,S'\in\mathcal S$
satisfy $U_S=U_{S'}$ and that $p_S$ and $p_{S'}$ have the same code. By density there is $x\in U_S$ with $r(x)=p_S\cup p_{S'}$. Then
$x\in S\cap S'$, so $S=S'$. Hence $\mathcal S$ is countable. $\blacksquare$
