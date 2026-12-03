---
name: Continuous functions at the ends
status: lean
lean: TopologyByExample.BernsteinNiemytzkiCorkscrew.ideal_values_eq
order: 20
---
## Statement

Every continuous function $f : X \to \mathbb{R}$ on the Bernstein–Niemytzki corkscrew takes the same value at $a^-$ and $a^+$.

## Proof

We first show that $f(a^+) \le f(a^-)$; applying the same inequality to $-f$ then gives $f(a^-) = f(a^+)$.

*Claim (Baire propagation on the Niemytzki plane).* Let $g : N \to \mathbb{R}$ be continuous, let $a \in \mathbb{R}$, and let $S \subseteq \mathbb{R}$ be Euclidean-dense with $g(x, 0) \le a$ for all $x \in S$. Then $\{x \in \mathbb{R} : g(x, 0) \le a\}$ contains a countable intersection of Euclidean dense open subsets of $\mathbb{R}$.

*Proof of claim.* For each $m, k \in \mathbb{N}$, define
$$E_{m, k} = \Bigl\{x \in \mathbb{R} : g(p) > a + \frac{1}{m + 1} \text{ for all } p \in D\Bigl(x, \frac{1}{k + 1}\Bigr)\Bigr\},$$
where $D(x, r) = \{(u, v) \in N : (u - x)^2 + v^2 < 2 r v\}$ is the open tangent disc of radius $r$ at $(x, 0)$. If $g(x, 0) > a$, choose $m$ with $a + \frac{1}{m + 1} < g(x, 0)$; continuity of $g$ at $(x, 0)$ yields $r > 0$ such that $g > a + \frac{1}{m + 1}$ on $D(x, r)$, and choosing $k$ with $\frac{1}{k + 1} < r$ gives $x \in E_{m, k}$. Thus $\{x \in \mathbb{R} : g(x, 0) > a\} \subseteq \bigcup_{m, k \in \mathbb{N}} E_{m, k}$.

We show that each Euclidean closure $\overline{E_{m, k}}$ has empty Euclidean interior. Suppose otherwise that some nonempty open interval $(u, v)$ is contained in $\overline{E_{m, k}}$, and set $u' = (2u + v)/3$, $v' = (u + 2v)/3$, and $r = \frac{1}{k + 1}$. For any point $p = (p_x, p_y) \in N$ with $p_x \in (u', v')$ and $0 < p_y < r$, choose $x \in E_{m, k}$ within $\min(p_x - u, v - p_x, 1, r p_y / 2)$ of $p_x$. Then $(p_x - x)^2 \le |p_x - x| < r p_y$ and $p_y^2 < r p_y$, so $(p_x - x)^2 + p_y^2 < 2 r p_y$, meaning $p \in D(x, r)$ and therefore $g(p) > a + \frac{1}{m + 1}$. On the other hand, because $S$ is Euclidean-dense, there is $s \in S \cap (u', v')$. Since $g(s, 0) \le a < a + \frac{1}{m + 1}$, continuity of $g$ at $(s, 0)$ yields $\rho > 0$ such that $g < a + \frac{1}{m + 1}$ on $D(s, \rho)$. Taking $t = \min(r / 2, \rho)$ gives $(s, t) \in D(s, \rho)$ with $s \in (u', v')$ and $0 < t < r$, a contradiction.

Hence each complement $\mathbb{R} \setminus \overline{E_{m, k}}$ is open and dense in $\mathbb{R}$, and their countable intersection is contained in $\{x \in \mathbb{R} : g(x, 0) \le a\}$. This proves the claim.

*Propagation along the corkscrew.* Suppose for contradiction that $f(a^-) < f(a^+)$, and put $c = (f(a^-) + f(a^+)) / 2$. Since $f^{-1}((-\infty, c))$ is an open neighbourhood of $a^-$ and $f^{-1}((c, \infty))$ is an open neighbourhood of $a^+$, there exist integers $N_1$ and $N_2$ such that $f(q_n(w)) < c$ for all $n \le N_1$ and $w \in N$, and $f(q_n(w)) > c$ for all $n \ge N_2$ and $w \in N$.

We prove by induction on $k \in \mathbb{N}$ that $\{x \in \mathbb{R} : f(q_{N_1 + k}(x, 0)) \le c\}$ contains a countable intersection $\bigcap_{j=0}^\infty U_j$ of Euclidean dense open subsets of $\mathbb{R}$. For $k = 0$, every $x \in \mathbb{R}$ satisfies $f(q_{N_1}(x, 0)) < c$, so we may take $U_j = \mathbb{R}$. For the inductive step from $k$ to $k + 1$, let $C_k = \bigcap_{j=0}^\infty U_j$ be given by the inductive hypothesis.
- If $N_1 + k$ is even, then by construction of $B$ the set $S = C_k \cap B$ is Euclidean-dense in $\mathbb{R}$. For every $x \in S$, $(x, 0) \in H$, so $q_{N_1 + k + 1}(x, 0) = q_{N_1 + k}(x, 0)$ and hence $f(q_{N_1 + k + 1}(x, 0)) \le c$.
- If $N_1 + k$ is odd, then $S = C_k \cap (\mathbb{R} \setminus B)$ is Euclidean-dense in $\mathbb{R}$, and for every $x \in S$, $(x, 0) \in K$, so $q_{N_1 + k + 1}(x, 0) = q_{N_1 + k}(x, 0)$ and again $f(q_{N_1 + k + 1}(x, 0)) \le c$.

In either case, applying the claim to $g = f \circ q_{N_1 + k + 1}$ with threshold $c$ completes the induction.

Finally, pick $k \in \mathbb{N}$ with $N_1 + k \ge N_2$, and let $C_k = \bigcap_{j=0}^\infty U_j$ be the resulting countable intersection of dense open sets. By construction of $B$, $C_k \cap B$ is dense in $\mathbb{R}$ and therefore nonempty. For any $x \in C_k \cap B$, we have both $f(q_{N_1 + k}(x, 0)) \le c$ and $f(q_{N_1 + k}(x, 0)) > c$, a contradiction. Thus $f(a^+) \le f(a^-)$, and replacing $f$ by $-f$ yields $f(a^-) = f(a^+)$. $\blacksquare$
