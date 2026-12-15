---
name: Linearly orderable spaces are countably metacompact
kind: implication
hypotheses: [linearly-orderable]
conclusion: countably-metacompact
status: lean
lean: TopologyByExample.OrderTopology.countablyMetacompactSpace
lean_proof: "by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact TopologyByExample.OrderTopology.countablyMetacompactSpace"
---
## Statement

Every [linearly orderable](../properties/linearly-orderable.md) space is [countably metacompact](../properties/countably-metacompact.md).

## Proof

*A criterion.* Suppose that for every increasing sequence $G_0 \subseteq G_1 \subseteq \cdots$ of open sets covering $X$ there are closed sets $C_n \subseteq G_n$ covering $X$. Then $X$ is countably metacompact. Indeed, let $\mathcal{U}$ be a countable open cover. If $X$ is empty there is nothing to prove; otherwise list $\mathcal{U}$, with repetitions if it is finite, as $U_0, U_1, \dots$, and put $G_n = U_0 \cup \dots \cup U_n$. Take closed $C_n \subseteq G_n$ covering $X$; replacing $C_n$ by $C_0 \cup \dots \cup C_n$, which still lies in $G_n$, we may assume they increase. Put $C_{-1} = \emptyset$ and $W_n = G_n \setminus C_{n-1}$, which is open. The sets $U_k \cap W_n$ with $k \le n$ form an open refinement of $\mathcal{U}$. It covers $X$: for $x \in X$ let $n$ be least with $x \in G_n$; then $x \notin G_{n-1} \supseteq C_{n-1}$, so $x \in W_n$, and $x \in U_k$ for some $k \le n$. It is point finite: if $x \in C_m$ then $x \notin W_n$ for $n > m$, so $x$ lies in at most $(m + 1)^2$ of the sets.

*The shrinking.* Let $X$ carry the order topology of a linear order and let $(G_n)$ be an increasing sequence of open sets covering $X$. For points $x, y$ write $[x, y]$ for the closed interval between them, in whichever order. Call $x$ and $y$ equivalent if $[x, y] \subseteq G_n$ for some $n$. This is an equivalence relation, since $[x, z] \subseteq [x, y] \cup [y, z]$ and the sequence increases. Each class $K$ is convex, and it is open: if $x \in G_n$, a basic neighbourhood $J$ of $x$ inside $G_n$ is convex, so $[x, y] \subseteq J \subseteq G_n$ for all $y \in J$. So the classes partition $X$ into open sets, each of which is therefore also closed.

In each class $K$ choose a point $p$ and let $S_m = \{y \in K : [p, y] \subseteq G_m\}$. Each $S_m$ is convex, the sets $S_m$ increase, and their union is $K$. If $z \in \overline{S_m} \setminus S_m$, then $z$ is not between two points of $S_m$, so either $z$ lies above all of $S_m$ or below all of it; in the first case $z$ is the least upper bound of $S_m$, since an upper bound $u < z$ would give the neighbourhood $\{w : w > u\}$ of $z$ missing $S_m$, and in the second case it is the greatest lower bound. So $\overline{S_m}$ adds at most two points to $S_m$. It lies in the closed set $K$, so each added point lies in some $S_j$ and hence in $G_j$. Therefore $\overline{S_m} \subseteq G_n$ for all large $n$.

Let $C_n$ be the union, over all classes $K$ and all $m \le n$ with $\overline{S_m} \subseteq G_n$ (for the sets $S_m$ of $K$), of the sets $\overline{S_m}$. Then $C_n \subseteq G_n$. The trace of $C_n$ on each class is a finite union of closed sets, and the classes are open and pairwise disjoint, so a point outside $C_n$ has a neighbourhood in its class missing $C_n$; hence $C_n$ is closed. Every $x \in X$ lies in some class $K$ and some $S_m$ of it, and $\overline{S_m} \subseteq G_n$ for some $n \ge m$, so $x \in C_n$. By the criterion, $X$ is countably metacompact. $\blacksquare$
