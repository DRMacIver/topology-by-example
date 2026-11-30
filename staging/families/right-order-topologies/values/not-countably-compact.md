---
property: countably-compact
value: false
when: [nonempty, no-bot, countable-coinitial]
status: lean
lean: TopologyByExample.RightOrderTopologies.not_countablyCompactSpace
---
Let $C \subseteq X$ be countable and coinitial: every $x \in X$ has some $c \in C$ with
$c \le x$. The open rays $(c, \to)$, $c \in C$, form a countable open cover of $X$: given
$x \in X$, there is $z < x$, since $X$ has no least element, and some $c \in C$ with $c \le z$, so
$x \in (c, \to)$. Suppose finitely many of them, $(c_1, \to), \dots, (c_n, \to)$, also cover $X$.
Since $X$ is nonempty, $n \ge 1$. Let $c$ be the least of $c_1, \dots, c_n$. Then $c$ lies in none
of these rays, a contradiction. So $X$ has a countable open cover with no finite subcover.
$\blacksquare$

Without nonemptiness the statement fails: the empty space is countably compact.
