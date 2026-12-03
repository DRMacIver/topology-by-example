---
name: Hereditary separability of every finite power
status: lean
lean: TopologyByExample.TodorcevicStrongSSpace.separableSpace_finite_power_subtype
order: 8
references:
- source: todorcevic-1989-partition
  locator: Chapter 2, pp. 23–26
---
## Statement

For every $r \in \mathbb{N}$, every subspace of $X^r$ is separable, where $X$ is Todorčević's strong S-space.

## Proof

We induct on $r \in \mathbb{N}$. For $r = 0$, the space $X^0$ is a singleton, so every subspace is empty or a singleton and hence separable.

Suppose $r \ge 1$ and the result holds for $r - 1$, and let $S \subseteq X^r$. Because $(\mathbb{N}^{\mathbb{N}})^r$ is second countable, its subspace $\{(f_{x_i})_{i < r} : x \in S\}$ is separable; choose a countable subset $D_0 \subseteq S$ whose image under $(x_i)_{i < r} \mapsto (f_{x_i})_{i < r}$ is dense in the image of $S$ in $(\mathbb{N}^{\mathbb{N}})^r$. Then $S \subseteq \operatorname{cl}_0 D_0$. By the [closure-strip comparison](closure-strips.md), there exists a countable ordinal $a < \omega_1$ such that
$$S \setminus \operatorname{cl} D_0 \subseteq \operatorname{cl}_0 D_0 \setminus \operatorname{cl} D_0 \subseteq \bigcup_{i < r} \bigcup_{\alpha \le a} \{x \in X^r : x_i = \alpha\}.$$

For each $i < r$ and $\alpha \le a$, the fibre $\{x \in X^r : x_i = \alpha\}$ is homeomorphic to $X^{r - 1}$. By the induction hypothesis, the subspace $S_{i, \alpha} = S \cap \{x \in X^r : x_i = \alpha\}$ has a countable dense subset $D_{i, \alpha} \subseteq S_{i, \alpha}$. Set
$$D = D_0 \cup \bigcup_{i < r} \bigcup_{\alpha \le a} D_{i, \alpha}.$$
Because $r$ is finite and $[0, a]$ is countable, $D$ is a countable subset of $S$. Every point of $S$ lies either in $\operatorname{cl} D_0 \subseteq \operatorname{cl} D$ or in some $S_{i, \alpha}$ and hence in $\operatorname{cl} D_{i, \alpha} \subseteq \operatorname{cl} D$. Therefore $D$ is dense in $S$, so $S$ is separable. $\blacksquare$
