---
property: normal
value: true
status: lean
lean: TopologyByExample.SigmaPowers.normalSpace
---
Fix a metric $d$ on $M$. Let $A$ and $B$ be disjoint closed subsets of $\Sigma(I,M)$. We show that
their closures in the compact Hausdorff space $M^I$ are disjoint. Disjoint open sets around these closures
then separate $A$ and $B$.

Suppose that $p$ lies in both closures. For finite $F\subseteq I$ and $n\in\mathbb N$ choose
$a_{F,n}\in A$ and $b_{F,n}\in B$ whose values at each $i\in F$ are within $1/(n+1)$ of $p(i)$.
Adding supports countably many times gives a countable set $J\subseteq I$ which contains the supports of
$a_{F,n}$ and $b_{F,n}$ for all $n$ and all finite $F\subseteq J$. Let $q$ agree with $p$ on $J$ and
equal $e$ off $J$, so that $q\in\Sigma(I,M)$.

Given a finite set $E\subseteq I$ and $\varepsilon>0$, put $F=E\cap J$ and take $n$ with
$1/(n+1)<\varepsilon$. On $F$ the point $a_{F,n}$ is within $\varepsilon$ of $q$, and on
$E\setminus J$ both take the value $e$. Hence $q\in\overline A=A$. In the same way $q\in B$, a contradiction. $\blacksquare$
