---
name: Comparing the two finite-power closures
status: lean
lean: TopologyByExample.TodorcevicStrongS.Space.closure_difference_bounded_strips
order: 7
references:
- source: todorcevic-1989-partition
  locator: Chapter 2, pp. 23–26
---
## Statement

For finite $r \ge 1$ and $D \subseteq X^r$, let $\operatorname{cl}_0 D$ denote the preimage under $(x_i)_{i < r} \mapsto (f_{x_i})_{i < r}$ of the closure of $\{(f_{d_i})_{i < r} : d \in D\}$ in $(\mathbb{N}^{\mathbb{N}})^r$ (with the product topology of Baire space), and let $\operatorname{cl} D$ denote the closure of $D$ in the product topology on $X^r$. Then there is a countable ordinal $a < \omega_1$ such that
$$\operatorname{cl}_0 D \setminus \operatorname{cl} D \subseteq \bigcup_{i < r} \{x \in X^r : x_i \le a\}.$$

## Proof

Suppose for contradiction that no such ordinal $a < \omega_1$ exists. Then the difference $E = \operatorname{cl}_0 D \setminus \operatorname{cl} D$ is cofinal in $\omega_1^r$: for every $a < \omega_1$ there is $x \in E$ with $a < x_i$ for all $i < r$.

For each $x \in E$, since $x \notin \operatorname{cl} D$ and the sets $B(x_i, n)$ decrease with $n$ and form a [neighbourhood base at $x_i$](compact-clopen-basis.md), there is a single depth $n \in \mathbb{N}$ such that $\prod_{i < r} B(x_i, n)$ is disjoint from $D$. Let $E_n$ consist of all $x \in E$ with this property for depth $n$. Then $E = \bigcup_{n \in \mathbb{N}} E_n$, so some $E_n$ is cofinal in $\omega_1^r$ (otherwise a countable supremum of coordinate bounds for the $E_n$ would bound $E$).

By definition of $\operatorname{cl}_0 D$, every tuple $(f_{y_i})_{i < r}$ with $y \in E_n$ lies in the closure of $\{(f_{d_i})_{i < r} : d \in D\}$ in $(\mathbb{N}^{\mathbb{N}})^r$. The [cofinal meeting theorem](cofinal-meeting.md) therefore yields $d \in D$ and $y \in E_n$ such that $d_i \in H_{y_i}$ and $f_{d_i} \mathbin{\upharpoonright} n = f_{y_i} \mathbin{\upharpoonright} n$ for all $i < r$. Because every $\alpha \in H_\beta$ belongs to $C_\beta$ (taking $\gamma = \alpha$ in the defining recursion for $C_\beta$), we obtain $d_i \in B(y_i, n)$ for every $i < r$. Thus $d \in D \cap \prod_{i < r} B(y_i, n)$, contradicting $y \in E_n$. $\blacksquare$
