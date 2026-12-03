---
name: Open covers have disjoint open refinements
status: lean
lean: TopologyByExample.RudinRealcompactification.exists_open_partition_refinement
references:
- source: rudin-1971-dowker
  locator: §IV.4, pp. 184–186
---
## Statement

Every open cover of $Y$ has a subordinate partition of $Y$ into open sets.

## Proof

Fix an open cover $\mathcal{C}$ of $Y$. Call an open subset of $Y$ *good* if it is contained in some member of $\mathcal{C}$. For each nonempty open set $U \subseteq Y$, define its coordinatewise supremum $t_U$ by $t_U(n) = \sup\{x(n) : x \in U\}$ for $n \ge 1$. Each $t_U(n)$ is a nonzero limit ordinal at most $\omega_n$, and $U \subseteq V$ implies $t_U(n) \le t_V(n)$ for all $n \ge 1$.

*Step 1: local refinement.* Given a nonempty open set $U \subseteq Y$, we partition $U$ into pairwise disjoint open subsets such that every piece $V$ that is not good satisfies $t_V(n) < t_U(n)$ for some $n \ge 1$.

If some $t_U(n)$ has countable cofinality, choose a strictly increasing cofinal sequence $(\alpha_k)_{k \in \mathbb{N}}$ in $t_U(n)$ with $\alpha_0 = 0$. No point $x \in U$ has $x(n) = t_U(n)$ because $\operatorname{cf}(x(n)) > \aleph_0$, so the sets $U_k = \{x \in U : \alpha_k < x(n) \le \alpha_{k+1}\}$ form a partition of $U$ into open sets, each with $t_{U_k}(n) \le \alpha_{k+1} < t_U(n)$.

Otherwise, $\operatorname{cf}(t_U(n)) > \aleph_0$ for every $n \ge 1$, so $t_U \in Y$. Choose a member of $\mathcal{C}$ containing $t_U$ and a basic box $(a, t_U]$ inside it, with $a(n) < t_U(n)$ for all $n \ge 1$. For each subset $S \subseteq \{1, 2, \dots\}$, let
$$
U_S = \{x \in U : x(n) \le a(n) \text{ for } n \in S,\; x(n) > a(n) \text{ for } n \notin S\}.
$$
Each coordinate cut $\{x \in Y : x(n) \le a(n)\}$ and its complement are open, so every $U_S$ is open because $Y$ is a [P-space](../p-space.md). The sets $U_S$ partition $U$. The piece $U_\emptyset$ lies inside $(a, t_U]$ and is therefore good, while every nonempty $S$ has some $n \in S$ giving $t_{U_S}(n) \le a(n) < t_U(n)$.

*Step 2: refinement through $\omega_1$.* Recursively define an open partition $\mathcal{P}_\alpha$ of $Y$ for each ordinal $\alpha < \omega_1$, writing $P_\alpha(x)$ for the unique cell of $\mathcal{P}_\alpha$ containing $x \in Y$. Start with $\mathcal{P}_0 = \{Y\}$. Given $\mathcal{P}_\beta$ for all $\beta < \alpha$, first form the common refinement whose cell at $x$ is $V_\alpha(x) = \bigcap_{\beta < \alpha} P_\beta(x)$; since $\alpha < \omega_1$ is countable and $Y$ is a P-space, each $V_\alpha(x)$ is open, and these sets partition $Y$. Then apply Step 1 to each cell $V_\alpha(x)$ to obtain $\mathcal{P}_\alpha$.

Fix $x \in Y$. For each $n \ge 1$, the ordinals $t_{P_\alpha(x)}(n)$ ($\alpha < \omega_1$) are nonincreasing and therefore attain a minimum at some $\alpha_n < \omega_1$. Choose $\beta < \omega_1$ above every $\alpha_n$, and put $\gamma = \beta + 1$. Then $t_{P_\gamma(x)}(n) = t_{P_\beta(x)}(n)$ for all $n \ge 1$, so by Step 1 the cell $P_\gamma(x)$ must be good.

*Step 3: collecting first good cells.* For each $x \in Y$, let $\alpha(x) < \omega_1$ be the least ordinal such that $P_{\alpha(x)}(x)$ is good, and set $G(x) = P_{\alpha(x)}(x)$. Suppose $G(x)$ and $G(y)$ intersect. Exchanging the roles of $x$ and $y$ if necessary, assume $\alpha(x) \le \alpha(y)$. Since $\mathcal{P}_{\alpha(y)}$ refines $\mathcal{P}_{\alpha(x)}$, the intersecting cells satisfy $G(y) \subseteq G(x)$, so $y \in G(x) = P_{\alpha(x)}(y)$. Because $G(x)$ is good, minimality of $\alpha(y)$ gives $\alpha(y) \le \alpha(x)$, whence $\alpha(x) = \alpha(y)$ and $G(x) = G(y)$. Thus the distinct sets $G(x)$ form a subordinate open partition of $Y$. $\blacksquare$
