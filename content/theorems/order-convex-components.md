---
name: Maximal convex subsets of a linearly ordered set
kind: general
status: lean
lean: TopologyByExample.BookOrderTopology.convex_component_spec
references:
  - {source: steen-seebach-2e, locator: 'Example 39, items 1–2, p. 66'}
---
## Statement

Let $X$ be a linearly ordered set, let $S \subseteq X$, and let $x \in S$. A subset $T \subseteq X$ is *order-convex* if $[u, v] \subseteq T$ whenever $u, v \in T$ with $u \le v$. Then the set
$$C_S(x) = \{y \in X : [\min\{x, y\}, \max\{x, y\}] \subseteq S\}$$
is an order-convex subset of $S$ containing $x$, and every order-convex subset of $S$ containing $x$ is contained in $C_S(x)$.

## Proof

For every $y \in C_S(x)$, we have $y \in [\min\{x, y\}, \max\{x, y\}] \subseteq S$, so $C_S(x) \subseteq S$. Since $x \in S$, the singleton interval $[x, x] = \{x\}$ lies in $S$, so $x \in C_S(x)$.

To see that $C_S(x)$ is order-convex, let $a, b \in C_S(x)$ and $a \le z \le b$. If $x \le z$, then $x \le z \le b$, so $[\min\{x, z\}, \max\{x, z\}] = [x, z] \subseteq [x, b] \subseteq S$. If $z < x$, then $a \le z < x$, so $[\min\{x, z\}, \max\{x, z\}] = [z, x] \subseteq [a, x] \subseteq S$. In either case $z \in C_S(x)$.

Finally, let $T \subseteq S$ be an order-convex subset containing $x$. For any $y \in T$, order-convexity of $T$ gives $[\min\{x, y\}, \max\{x, y\}] \subseteq T \subseteq S$, so $y \in C_S(x)$. Hence $T \subseteq C_S(x)$. $\blacksquare$
