---
name: Sequentiality and Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: sequential
status: lean
lean: TopologyByExample.AlexandroffDuplicate.sequentialSpace_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[sequential](../properties/sequential.md) if and only if $X$ is sequential.

## Proof

The continuous projection $p$ has a continuous section $i$, so it is a quotient map
and carries sequentiality to $X$.

Conversely, suppose $X$ is sequential and $S\subseteq D(X)$ is sequentially closed.
Every outer point in $\overline S$ belongs to $S$.

Fix $i(x)\in\overline S$ and put
$E=\{y:o(y)\in S\text{ and every neighbourhood of }x\text{ contains }y\}$. If $E$ is
infinite, take a sequence of distinct points in $E$. Their outer copies converge to
$i(x)$ because any basic neighbourhood excludes only finitely many of them. Thus
$i(x)\in S$ in this case.

If $E$ is finite, put $T=S\setminus o[E]$. Then $x\in\overline{p[T]}$ since $B(U,E)$
meets $S$ for every open neighbourhood $U$ of $x$. Let $A$ consist of the points $z$
for which some $t\in T$ satisfies $p(t)\in U$ for every neighbourhood $U$ of $z$.

To see that $A$ is closed, take $z_n\in A$ converging to $z$ and choose witnesses
$t_n$. Then $p(t_n)\to z$. If some outer point occurs infinitely often among the
$t_n$, it witnesses $z\in A$. Otherwise $(t_n)$ eventually avoids each finite set of
outer points, so $t_n\to i(z)$. Sequential closedness gives $i(z)\in S$, hence
$i(z)\in T$, again witnessing $z\in A$. Thus $A$ is sequentially closed and therefore
closed.

Since $p[T]\subseteq A$, we have $x\in A$. A witness for $x$ cannot be outer by the
definition of $E$. For an inner witness $i(y)$, the constant sequence at $i(y)$
converges to $i(x)$, giving $i(x)\in S$. Hence $S$ is closed. $\blacksquare$
