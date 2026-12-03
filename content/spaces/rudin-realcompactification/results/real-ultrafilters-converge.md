---
name: Real-convergent ultrafilters converge
status: lean
lean: TopologyByExample.RudinRealcompactification.le_nhds_ultrafilterLimit
references:
- source: simon-1971-rudin
  locator: Theorems 2–3, pp. 829–833
  note: Coordinate-cut argument; the starting ordinal bounds in this paper are larger.
---
## Statement

Let $\mathcal{U}$ be an ultrafilter on $Y$. If every continuous function $f : Y \to \mathbb{R}$ has a finite limit along $\mathcal{U}$, then $\mathcal{U}$ converges in $Y$.

## Proof

*Step 1: countable intersections of clopen members.* Let $(A_j)_{j \in \mathbb{N}}$ be a sequence of clopen sets in $\mathcal{U}$; we show that $A = \bigcap_{j \in \mathbb{N}} A_j$ belongs to $\mathcal{U}$. Suppose not; since $\mathcal{U}$ is an ultrafilter, $Y \setminus A \in \mathcal{U}$. Define $f : Y \to \mathbb{R}$ by setting $f(x) = 0$ for $x \in A$, and for $x \in Y \setminus A$ letting $f(x)$ be the least $j \in \mathbb{N}$ such that $x \notin A_j$. Because $Y$ is a [P-space](../p-space.md), $A$ is clopen, and for each $k \in \mathbb{N}$ the level set $f^{-1}(\{k\})$ is either $A \cup (Y \setminus A_0)$ (for $k = 0$) or $A_0 \cap \dots \cap A_{k-1} \cap (Y \setminus A_k)$ (for $k \ge 1$), hence open. Thus $f$ is continuous. For every $N \in \mathbb{N}$, the set $\left(\bigcap_{j < N} A_j\right) \cap (Y \setminus A)$ belongs to $\mathcal{U}$ and on it $f(x) \ge N$, contradicting that $f$ has a finite real limit along $\mathcal{U}$.

*Step 2: constructing the limit point.* For each $n \ge 1$, the set $\{x \in Y : x(n) \le \omega_n\} = Y$ belongs to $\mathcal{U}$, so we may define $t(n)$ to be the least ordinal $\alpha \le \omega_n$ such that the clopen coordinate cut $\{x \in Y : x(n) \le \alpha\}$ belongs to $\mathcal{U}$. Because every point $x \in Y$ has $x(n) \ge \omega_1$, we have $\{x \in Y : x(n) \le 0\} = \emptyset \notin \mathcal{U}$, so $t(n) > 0$. Moreover, $t(n)$ cannot be a successor ordinal $\alpha + 1$, because no point of $Y$ has coordinate $\alpha + 1$, which would make $\{x \in Y : x(n) \le \alpha\} = \{x \in Y : x(n) \le \alpha + 1\} \in \mathcal{U}$, contradicting minimality.

If $t(n)$ had countable cofinality, choose a cofinal sequence $(\alpha_j)_{j \in \mathbb{N}}$ strictly below $t(n)$. By minimality of $t(n)$, each clopen set $\{x \in Y : x(n) > \alpha_j\}$ belongs to $\mathcal{U}$. By Step 1, intersecting these countably many clopen sets with $\{x \in Y : x(n) \le t(n)\} \in \mathcal{U}$ yields a member of $\mathcal{U}$, which is therefore nonempty and contains a point $x \in Y$ with $x(n) = t(n)$. This contradicts $\operatorname{cf}(x(n)) > \aleph_0$. Hence $\operatorname{cf}(t(n)) > \aleph_0$ for every $n \ge 1$, so $t \in Y$.

*Step 3: convergence.* For any basic neighbourhood $(a, t]$ of $t$ (with $a(n) < t(n)$ for all $n \ge 1$), each set $\{x \in Y : a(n) < x(n) \le t(n)\}$ is clopen and belongs to $\mathcal{U}$ by minimality of $t(n)$. By Step 1, their countable intersection $(a, t]$ belongs to $\mathcal{U}$. Hence every neighbourhood of $t$ belongs to $\mathcal{U}$, so $\mathcal{U}$ converges to $t$. $\blacksquare$
