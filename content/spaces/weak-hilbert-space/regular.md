---
value: true
status: lean
lean: instance
---
Given a closed set $F \subseteq H$ and a point $x \notin F$, choose a basic
weak neighbourhood $U = \{y \in H : |\langle y - x, u_j \rangle| < \varepsilon \text{ for } j = 1, \dots, m\}$
of $x$ disjoint from $F$. Let
$$V = \{y \in H : |\langle y - x, u_j \rangle| < \varepsilon/2 \text{ for } j = 1, \dots, m\}$$
and
$$K = \{y \in H : |\langle y - x, u_j \rangle| \le \varepsilon/2 \text{ for } j = 1, \dots, m\}.$$
Then $V$ is an open neighbourhood of $x$, $K$ is weakly closed, and
$V \subseteq K \subseteq U$, so $H \setminus K$ is an open neighbourhood
of $F$ disjoint from $V$. $\blacksquare$
