---
value: false
status: lean
lean: TopologyByExample.HausdorffBranchSpace.not_frechetUrysohnSpace
---
Let $a$ be the auxiliary ordinal of the [proof that the space is not regular](regular.md). Let $A$ be the set of all nodes that are different from all $b_k(a)$.

*The point $a$ is in the closure of $A$.* Let $O$ be an open set that contains $a$. There is $m$ such that $O$ contains every ordinal $b\le a$ whose code agrees with $c(a)$ in the first $m$ places. Uncountably many codes agree with $c(a)$ in the first $m$ places. Let $d\ne a$ be an ordinal with such a code, and choose $i$ such that $c(d)$ and $c(a)$ differ in one of the first $i$ places. There is an ordinal $e\le a$ whose code agrees with $c(d)$ in the first $\max(m,i)$ places. Then $e\in O$, so $b_k(e)\in O$ for all sufficiently large $k$. If $k\ge i$, then $b_k(e)\in A$.

*No sequence in $A$ converges to $a$.* Suppose that $x_j\in A$ and $x_j\to a$. We show that the complement of $\{x_j:j\in\mathbb N\}$ is open. It contains all ordinals and all nodes $b_k(a)$. Let $b\neq a$ be an ordinal, and choose $i$ such that $c(b)$ and $c(a)$ differ in one of the first $i$ places. The cylinder of $b_i(a)$ is an open neighbourhood of $a$, so it contains all but finitely many $x_j$. It contains no $b_k(b)$ with $k\ge i$. Hence $b_k(b)$ is one of the points $x_j$ for only finitely many $k$. So the complement of $\{x_j:j\in\mathbb N\}$ is an open neighbourhood of $a$, which contradicts the convergence. $\blacksquare$
