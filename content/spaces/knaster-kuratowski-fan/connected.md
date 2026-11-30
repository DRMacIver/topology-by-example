---
value: true
status: lean
lean: TopologyByExample.KnasterKuratowskiFan.preconnectedSpace
---
Let $A \subseteq K$ be open and closed in $K$. We show that $A$ is empty or all of $K$. Replacing
$A$ by $K \setminus A$ if necessary, we may assume $p \in A$, and we show $A = K$.

Since $A$ is open in $K$, there is $r > 0$ such that every point of $K$ within distance $r$ of $p$
lies in $A$. For $c \in [0, 1]$ and $0 \le y \le \tfrac12$,
$$\ell(c, y) - p = \bigl((c - \tfrac12)(1 - 2y),\ y - \tfrac12\bigr) = (\tfrac12 - y)(2c - 1,\ -1),$$
so the distance from $\ell(c, y)$ to $p$ is $(\tfrac12 - y)\sqrt{(2c - 1)^2 + 1} \le
\sqrt2\,(\tfrac12 - y)$.

Let $x \in K$, $x \ne p$; then $x = \ell(c, y)$ for some $c \in C$ and $0 \le y < \tfrac12$. Choose
$y'$ with $\max(0, \tfrac12 - r/2) < y' < \tfrac12$, rational if $c \in E$ and irrational if
$c \in F$. Then $x' = \ell(c, y')$ is a point of $K \setminus \{p\}$ on the same segment $L(c)$ as
$x$, and its distance to $p$ is at most $\sqrt2\, r/2 < r$, so $x' \in A$. The set
$A \cap (K \setminus \{p\})$ is open and closed in the
[punctured fan](../punctured-knaster-kuratowski-fan/index.md) $K^* = K \setminus \{p\}$ and contains
$x'$, so by the
[description of the open and closed sets of $K^*$](../punctured-knaster-kuratowski-fan/results/quasi-components.md)
it contains every point of $K^*$ on $L(c)$, among them $x$. So $A = K$. $\blacksquare$
