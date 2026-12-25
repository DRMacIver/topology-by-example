---
value: true
status: lean
lean: TopologyByExample.PuncturedSigmaCube.fanTightness
---
Let $x \in X$ and let $(S_n)_{n \in \mathbb{N}}$ be a sequence of subsets of $X$ with $x \in \overline{S_n}$ for all $n$. For every point $y \in X$, fix a surjection $e_y : \mathbb{N} \to \operatorname{supp}(y)$ (each support is countable and nonempty). Define a sequence $(a_n)_{n \in \mathbb{N}}$ recursively with $a_n \in S_n$ as follows, writing $b_0 = x$ and $b_{n + 1} = a_n$: at stage $n$, let $F_n = \{e_{b_k}(m) : k \le n,\, m \le n\}$, which is a finite subset of $\Lambda$. Because $x \in \overline{S_n}$, choose $a_n \in S_n$ such that $|a_n(i) - x(i)| < 1 / (n + 1)$ for every $i \in F_n$.

We show that $(a_n)$ converges to $x$ in $X$, which puts $x$ in the closure of $\{a_n : n \in \mathbb{N}\}$. Fix $i \in \Lambda$. If $i = e_{b_k}(m)$ for some $k, m \in \mathbb{N}$, then $i \in F_n$ for all $n \ge \max(k, m)$, so $|a_n(i) - x(i)| < 1 / (n + 1) \to 0$. Otherwise $i$ lies outside $\operatorname{supp}(x)$ and outside $\operatorname{supp}(a_n)$ for every $n$, so $a_n(i) = 0 = x(i)$ for all $n$. Thus $a_n \to x$ coordinatewise, and hence in $X$. $\blacksquare$
