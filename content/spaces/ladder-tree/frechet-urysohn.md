---
value: true
status: lean
lean: instance
---
Let $x\in\overline A\setminus A$. We find a sequence in $A$ converging to $x$.

*Nodes.* Let $x=t$ be a node, and let $S$ be the set of all $\alpha$ for which $[t\alpha]$ meets $A$. If $S$ were finite,
then $[t]\setminus\bigcup_{\alpha\in S}[t\alpha]$ would be a neighbourhood of $t$ disjoint from $A$. So there are distinct
ordinals $\alpha_n\in S$ for $n\in\mathbb N$. Choose $x_n\in A\cap[t\alpha_n]$. An open set containing $t$ contains
$[t\alpha]$ for all but finitely many $\alpha$, so it contains $x_n$ for all large $n$.

*Branches.* Let $x=b_\delta$, and let $t_n$ consist of its first $n$ terms. Choose $x_n\in A\cap[t_n]$. Every open set
containing $b_\delta$ contains some $[t_m]$, and so all $x_n$ with $n\ge m$. $\blacksquare$
