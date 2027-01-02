---
value: true
status: lean
lean: TopologyByExample.DihedralIntegers.compactSpace
---
We show that every [ultrafilter](../../glossary/filter-and-ultrafilter.md) $u$ on $\mathbb Z$ converges in $X$. This is clear if $u$ contains a
one-point set. Otherwise all members of $u$ are infinite. As $\mathbb Z_2$ is compact, there is $m\in\mathbb Z_2$ such that for every
neighbourhood $W$ of $m$ the set $W\cap\mathbb Z$ belongs to $u$.

We show that $u$ converges to $\varphi(m)$. Suppose that $V$ is an open set that contains $\varphi(m)$ and does not belong to $u$. Then
$Y=\mathbb Z\setminus V$ belongs to $u$. For every neighbourhood $W$ of $m$ the set $W\cap Y$ belongs to $u$ and is infinite. So
$m\in L(Y)$. Since $Y$ is a closed set other than $\mathbb Z$, it follows that $\varphi(m)\in Y$, a contradiction. $\blacksquare$
