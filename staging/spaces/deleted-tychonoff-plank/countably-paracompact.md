---
value: false
status: lean
lean: TopologyByExample.DeletedTychonoffPlank.not_countablyParacompactSpace
---
For each natural number $n$ let $F_n = \{(\omega_1, m) : m \ge n\}$, a tail of the right edge.

*The sets $F_n$ are closed in $D$, decrease and have empty intersection.* The set $F_n$ is the
trace on $D$ of the set $\{\omega_1\} \times ([0, \omega] \setminus \{0, \dots, n - 1\})$, which is
closed in $T$, since a finite set of natural numbers is open in $[0, \omega]$. The sets
decrease, $F_0 \supseteq F_1 \supseteq \cdots$, by their definition. A point of $D$ on the right
edge is $(\omega_1, m)$ for a natural number $m$, and it does not lie in $F_{m+1}$; no other point
lies in $F_0$.

Suppose that $D$ is countably paracompact. By the theorem on
[decreasing closed sets with empty intersection in a countably paracompact space](../../theorems/countably-paracompact-decreasing-closed-sets.md),
there are open sets $G_0 \supseteq G_1 \supseteq \cdots$ of $D$ with $F_n \subseteq G_n$ for every
$n$ and $\bigcap_n \overline{G_n} = \emptyset$. We find a point in every $\overline{G_n}$.

Fix $m$. The map $s \mapsto (s, m)$ from $[0, \omega_1]$ to $D$ is continuous, and
$(\omega_1, m) \in F_m \subseteq G_m$, so $\{s : (s, m) \in G_m\}$ is a neighbourhood of
$\omega_1$ in $[0, \omega_1]$. The sets $\{s : b < s \le \omega_1\}$ with $b < \omega_1$ form a
neighbourhood base at $\omega_1$, since
[$[0, \omega_1]$ carries the order topology](../omega-one-plus-one/results/ordinal-space.md). So
there is a countable ordinal $b_m$ with $(s, m) \in G_m$ for every countable ordinal $s > b_m$.

The set $\{b_m : m \in \mathbb{N}\}$ is countable, so
[it has an upper bound in $\omega_1$](../omega-one/results/countable-sets-bounded.md), and since
[$\omega_1$ has no greatest element](../omega-one/results/no-greatest-element.md) there is a
countable ordinal $\beta$ with $\beta > b_m$ for every $m$. Then $(\beta, m) \in G_m$ for every
$m$, and so $(\beta, m) \in G_n$ whenever $m \ge n$, as the $G_n$ decrease.

The points $(\beta, m)$ converge to $(\beta, \omega)$ as $m \to \infty$, which is a point of $D$.
For each $n$, all but finitely many of them lie in $G_n$, so $(\beta, \omega) \in \overline{G_n}$.
Hence $(\beta, \omega) \in \bigcap_n \overline{G_n}$, a contradiction. $\blacksquare$
