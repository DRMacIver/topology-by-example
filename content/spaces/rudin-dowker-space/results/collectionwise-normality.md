---
name: Disjoint neighbourhoods for every discrete family
status: lean
lean: TopologyByExample.RudinDowker.collectionwise_normal
references:
- source: rudin-1971-dowker
  locator: §III, Lemmas 4–6 and final refinement, pp. 181–184
---
## Statement

Let $(H_i)_{i \in J}$ be a discrete family of subsets of Rudin’s Dowker space $X$: every point of $X$ has an open neighbourhood meeting at most one $H_i$. Then there are pairwise disjoint open sets $U_i$ with $H_i \subseteq U_i$ for every $i \in J$.

## Proof

Put $H = \bigcup_{i \in J} H_i$, and call a subset of $X$ *good* if it meets at most one $H_i$. For a nonempty open set $W \subseteq X$, define its coordinatewise supremum $t_W$ by $t_W(n) = \sup\{x(n) : x \in W\}$ for $n \ge 1$. Each $t_W(n)$ is a limit ordinal with $t_W(n) \le \omega_n$.

*Step 1: local refinement.* Given a nonempty open set $W \subseteq X$, we partition $W$ into pairwise disjoint open subsets such that every piece that is not good has $t_V(n) < t_W(n)$ for at least one coordinate $n \ge 1$.

If some $t_W(n)$ has countable cofinality, choose a strictly increasing cofinal sequence $(\alpha_k)_{k \in \mathbb{N}}$ in $t_W(n)$, with $\alpha_0 = 0$. No point $x \in W$ has $x(n) = t_W(n)$, because $\operatorname{cf}(x(n)) > \aleph_0$. The strips $W_k = \{x \in W : \alpha_k < x(n) \le \alpha_{k+1}\}$ are pairwise disjoint open subsets partitioning $W$, and each satisfies $t_{W_k}(n) \le \alpha_{k+1} < t_W(n)$.

Now suppose $\operatorname{cf}(t_W(n)) > \aleph_0$ for every $n \ge 1$. Define the binary relation $P(x, y)$ to mean that $x \in H_i$ and $y \in H_j$ for distinct indices $i \ne j$. Discreteness of $(H_i)_{i \in J}$ means that every point of $X$ has an open neighbourhood containing no pair satisfying $P$. By the theorem on [cones avoiding a locally avoidable relation](cone-separation.md), there is a function $f$ with $f(n) < t_W(n)$ for all $n \ge 1$ such that the box $(f, t_W]$ is good.

For each subset $S \subseteq \{1, 2, \dots\}$, let
$$
W_S = \{x \in W : x(n) \le f(n) \text{ for } n \in S,\; x(n) > f(n) \text{ for } n \notin S\}.
$$
Each coordinate cut $\{x \in X : x(n) \le f(n)\}$ and its complement are open, so every $W_S$ is a countable intersection of open sets and hence open because $X$ is a [P-space](../p-space.md). The sets $W_S$ are pairwise disjoint and partition $W$. The piece $W_\emptyset$ is contained in $(f, t_W]$ and is therefore good, while every nonempty $S$ has some $n \in S$ giving $t_{W_S}(n) \le f(n) < t_W(n)$.

*Step 2: refinement through $\omega_1$.* We recursively construct for each ordinal $\alpha < \omega_1$ an assignment $x \mapsto W_\alpha(x)$ sending each $x \in H$ to an open neighbourhood $W_\alpha(x)$ of $x$ such that for all $x, y \in H$, the sets $W_\alpha(x)$ and $W_\alpha(y)$ are either equal or disjoint. Given $W_\beta$ for all $\beta < \alpha$, set $V_\alpha(x) = \bigcap_{\beta < \alpha} W_\beta(x)$ (with $V_0(x) = X$). Because $\alpha < \omega_1$ is countable and $X$ is a P-space, each $V_\alpha(x)$ is open, and any two sets $V_\alpha(x)$ and $V_\alpha(y)$ are equal or disjoint. Apply Step 1 to each distinct set $V_\alpha(x)$, and let $W_\alpha(x)$ be the piece of its partition containing $x$.

By construction, $W_\alpha(x) \subseteq W_\beta(x)$ whenever $\beta < \alpha$. Hence for any $\beta \le \alpha$ and $x, y \in H$, if $W_\alpha(x)$ meets $W_\beta(y)$, then $W_\beta(x)$ meets $W_\beta(y)$, so $W_\beta(x) = W_\beta(y)$ and therefore $W_\alpha(x) \subseteq W_\beta(y)$.

Fix $x \in H$. For each $n \ge 1$, the ordinals $t_{W_\alpha(x)}(n)$ ($\alpha < \omega_1$) attain a minimum at some $\alpha_n < \omega_1$. Choose $\beta < \omega_1$ with $\beta > \alpha_n$ for every $n \ge 1$, and put $\gamma = \beta + 1$. Because $W_\gamma(x) \subseteq W_\beta(x) \subseteq W_{\alpha_n}(x)$, we have $t_{W_\gamma(x)}(n) = t_{W_\beta(x)}(n)$ for all $n \ge 1$, so no coordinate supremum decreases strictly at stage $\gamma$; by Step 1, $W_\gamma(x)$ must be good.

*Step 3: disjoint open neighbourhoods.* For each $i \in J$, let $U_i$ be the union of all good cells $W_\alpha(x)$ ($\alpha < \omega_1$, $x \in H$) that meet $H_i$. Each $U_i$ is open and contains $H_i$, because every $x \in H_i$ lies in some good cell $W_\gamma(x)$. If $U_i \cap U_j \ne \emptyset$, then some good cell $W_\alpha(x)$ meeting $H_i$ intersects some good cell $W_\beta(y)$ meeting $H_j$. Exchanging the roles of $(i, \alpha, x)$ and $(j, \beta, y)$ if necessary, assume $\beta \le \alpha$. Then $W_\alpha(x) \subseteq W_\beta(y)$, so the good cell $W_\beta(y)$ meets both $H_i$ and $H_j$, forcing $i = j$. Thus the sets $U_i$ are pairwise disjoint. $\blacksquare$
