---
value: true
status: lean
lean: TopologyByExample.NaturalsContinuumPower.closedDiscreteContinuum
---
For each $a \in I$, define $d_a \in \mathbb{N}^I$ by $d_a(a) = 0$ and
$$
d_a(t) = \lceil 1/|a - t| \rceil + 1 \qquad (t \ne a).
$$
Let $D = \{d_a : a \in I\}$. For each $a \in I$, the function $d_a$ is the unique element of $D$ satisfying $f(a) = 0$, so the map $a \mapsto d_a$ is injective (giving $|D| = \mathfrak{c}$) and the open set $\{f \in \mathbb{N}^I : f(a) = 0\}$ meets $D$ only at $d_a$. Thus $D$ is discrete.

To show that $D$ is closed, let $p \in \overline{D}$.

*Case 1: $p(a) = 0$ for some $a \in I$.* For any $t \in I$, the basic neighbourhood $\{f \in \mathbb{N}^I : f(a) = 0,\ f(t) = p(t)\}$ of $p$ meets $D$. Because $d_a$ is the unique element of $D$ taking the value $0$ at $a$, this neighbourhood must contain $d_a$, so $p(t) = d_a(t)$. Since $t \in I$ was arbitrary, $p = d_a \in D$.

*Case 2: $p(t) > 0$ for all $t \in I$.* For each $t \in I$, the Euclidean open interval $(t - 1/(p(t) + 1), t + 1/(p(t) + 1))$ contains $t$. Since $I$ is compact in the Euclidean topology, finitely many of these intervals cover $I$; let $F \subseteq I$ be the finite set of their centres. The basic neighbourhood $\{f \in \mathbb{N}^I : f(t) = p(t) \text{ for all } t \in F\}$ of $p$ must contain $d_a$ for some $a \in I$. Choose $t \in F$ such that $|a - t| < 1/(p(t) + 1)$. If $a = t$, then $p(t) = d_a(t) = 0$, contradicting $p(t) > 0$. If $a \ne t$, then $1/|a - t| > p(t) + 1$, so $d_a(t) = \lceil 1/|a - t| \rceil + 1 > p(t)$, contradicting $d_a(t) = p(t)$.

Thus Case 2 cannot occur, and $D$ is closed. $\blacksquare$
