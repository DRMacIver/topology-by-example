---
name: Perfect normality of every finite power
status: lean
lean: TopologyByExample.TodorcevicStrongSSpace.perfectlyNormalSpace_finite_power
order: 9
references:
- source: todorcevic-1989-partition
  locator: Chapter 2, pp. 23–26
---
## Statement

For every $r \in \mathbb{N}$, the finite power $X^r$ is [perfectly normal](../../../properties/perfectly-normal.md), where $X$ is Todorčević's strong S-space.

## Proof

*Every open subset of $X^r$ is a countable union of clopen sets.* We prove this stronger assertion by induction on $r \in \mathbb{N}$. For $r = 0$, $X^0$ is a singleton, whose open sets $\emptyset$ and $X^0$ are clopen. Now suppose $r \ge 1$ and the claim holds for $r - 1$. Let $U \subseteq X^r$ be open, and put $K = X^r \setminus U$. Write $\Phi : X^r \to (\mathbb{N}^{\mathbb{N}})^r$ for the continuous map $\Phi(x) = (f_{x_i})_{i < r}$, and let $\operatorname{cl}_0 K = \Phi^{-1}(\overline{\Phi(K)})$, where the closure is in $(\mathbb{N}^{\mathbb{N}})^r$.

*The ambient open part $X^r \setminus \operatorname{cl}_0 K$.* The open subset $(\mathbb{N}^{\mathbb{N}})^r \setminus \overline{\Phi(K)}$ of $(\mathbb{N}^{\mathbb{N}})^r$ is a countable union of basic clopen cylinders, because $(\mathbb{N}^{\mathbb{N}})^r$ has a countable base of clopen cylinders. By continuity of $\Phi$, its preimage $X^r \setminus \operatorname{cl}_0 K$ is a countable union of clopen subsets of $X^r$, all contained in $X^r \setminus K = U$.

*The bounded strips covering $U \cap \operatorname{cl}_0 K$.* By the [closure-strip comparison](closure-strips.md), there exists $a < \omega_1$ such that
$$U \cap \operatorname{cl}_0 K = \operatorname{cl}_0 K \setminus K \subseteq \bigcup_{i < r} \bigcup_{\alpha \le a} \{x \in X^r : x_i = \alpha\}.$$
For each $i < r$ and $\alpha \le a$, enlarge the fibre $\{x_i = \alpha\}$ to the strip $W_{i, \alpha} = \{x \in X^r : x_i \in C_\alpha\}$, which is clopen in $X^r$ since $C_\alpha = B(\alpha, 0)$ is [clopen](compact-clopen-basis.md) in $X$.

Because $C_\alpha$ is countable and first countable with a clopen neighbourhood base at each point, $C_\alpha$ has a countable clopen base $\{V_k : k \in \mathbb{N}\}$. Identifying $W_{i, \alpha}$ with $X^{r - 1} \times C_\alpha$, let $G_k \subseteq X^{r - 1}$ be the union of all open $G \subseteq X^{r - 1}$ with $G \times V_k \subseteq U \cap W_{i, \alpha}$. Then $G_k$ is open in $X^{r - 1}$ and $U \cap W_{i, \alpha} = \bigcup_{k \in \mathbb{N}} (G_k \times V_k)$. By the induction hypothesis, each $G_k$ is a countable union of clopen subsets of $X^{r - 1}$, so $U \cap W_{i, \alpha}$ is a countable union of clopen subsets of $W_{i, \alpha}$, which remain clopen in $X^r$. Taking the union over the countably many pairs $(i, \alpha)$ with $i < r$ and $\alpha \le a$, together with $X^r \setminus \operatorname{cl}_0 K$, expresses $U$ as a countable union of clopen subsets of $X^r$.

*Perfect normality.* Complementing shows that every closed subset of $X^r$ is a countable intersection of open sets, hence a $G_\delta$ set. For normality, let $A, B \subseteq X^r$ be disjoint closed sets. Write the open sets $X^r \setminus B = \bigcup_{n \in \mathbb{N}} C_n$ and $X^r \setminus A = \bigcup_{n \in \mathbb{N}} D_n$ as countable unions of clopen sets, and define
$$U_A = \bigcup_{n \in \mathbb{N}} \Bigl(C_n \setminus \bigcup_{k \le n} D_k\Bigr), \qquad U_B = \bigcup_{n \in \mathbb{N}} \Bigl(D_n \setminus \bigcup_{k \le n} C_k\Bigr).$$
Each term is clopen, so $U_A$ and $U_B$ are open. Every $x \in A$ lies in some $C_n$ and in no $D_k$, so $A \subseteq U_A$, and symmetrically $B \subseteq U_B$. Moreover, $U_A \cap U_B = \emptyset$: a point belonging to both $C_n \setminus \bigcup_{k \le n} D_k$ and $D_m \setminus \bigcup_{k \le m} C_k$ gives a contradiction whether $n \le m$ or $m \le n$. Thus $X^r$ is normal with every closed set $G_\delta$, hence perfectly normal. $\blacksquare$
