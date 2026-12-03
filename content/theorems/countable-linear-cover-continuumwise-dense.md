---
name: Countable linear covers give continuumwise-dense sets
kind: general
status: lean
lean: TopologyByExample.CountableLinearCover.exists_countable_meets_subcontinua
---
## Statement

A subset $D \subseteq X$ is *continuumwise dense* if it meets every compact connected subset of $X$ with at least two points. Suppose that a metric space $X$ is covered by a sequence $(K_n)_{n \in \mathbb{N}}$ of compact subsets, each admitting a continuous injective map $c_n : K_n \to \mathbb{R}$. Then $X$ has a countable continuumwise-dense subset.

## Proof

For each $n \in \mathbb{N}$, let $D_n = c_n^{-1}(\mathbb{Q}) \subseteq K_n$, and set $D = \bigcup_{n \in \mathbb{N}} D_n$. Because each $c_n$ is injective and $\mathbb{Q}$ is countable, each $D_n$ is countable, and therefore $D$ is countable.

Now let $C \subseteq X$ be a compact connected subset with at least two points. Because each $K_n$ is compact in the metric space $X$, each $C \cap K_n$ is closed in $C$, and these sets cover the compact metric space $C$. By the Baire category theorem, some $C \cap K_n$ has nonempty interior in $C$. Pick a point $a$ in the interior of $C \cap K_n$ relative to $C$, and pick another point $b \in C \setminus \{a\}$. Choose $r > 0$ small enough that $r < d(a, b)$ and the closed ball $B = \{x \in C : d(a, x) \le r\}$ in $C$ is contained in $C \cap K_n$.

Set $U = C \setminus B$. Then $U$ is open in $C$, contains $b$, and does not contain $a$. By the [boundary bumping lemma](sierpinski-theorem.md) applied to $C$ and $U$, the connected component $E$ of $a$ in $C \setminus U = B$ meets $\overline{U}$ (closure in $C$). Since the open ball $\{x \in C : d(a, x) < r\}$ is disjoint from $U$ and hence from $\overline{U}$, $E$ contains a point $z$ with $d(a, z) = r > 0$, so $z \ne a$. Because $E \subseteq B \subseteq K_n$ is connected and $c_n : K_n \to \mathbb{R}$ is continuous and injective, $c_n(E)$ is a connected subset of $\mathbb{R}$ containing the two distinct points $c_n(a)$ and $c_n(z)$. By the intermediate value theorem, $c_n(E)$ contains the interval between them and therefore contains a rational number $q$. The point $x \in E \subseteq C \cap K_n$ with $c_n(x) = q$ belongs to $C \cap D$. $\blacksquare$
