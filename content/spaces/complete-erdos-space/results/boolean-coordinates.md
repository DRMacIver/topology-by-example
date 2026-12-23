---
name: Boolean coordinates
status: lean
lean: TopologyByExample.OpenProblems.Solutions.ErdosCoding.homeomorph
---
## Statement

Let $B$ be the set of all square-summable real families $(b_{k,j})_{k,j \in \mathbb{N}}$ with $b_{k,j} \in \{0, 1/(k+1)\}$ for all $k$ and $j$, with the $\ell^2$ metric. Complete Erdős space is homeomorphic to $B$.

## Proof

For $x \in E_c$ and $k \in \mathbb{N}$ let $L_k(x) = \{i : x_i = 1/(k+1)\}$. These sets are finite and disjoint, they determine $x$, and
$$\lVert x \rVert_2^2 = \sum_k \frac{|L_k(x)|}{(k+1)^2}.$$
Every sequence of disjoint finite sets for which this sum is finite arises from a point of $E_c$. For $b \in B$ put $M_k(b) = \{j : b_{k,j} \ne 0\}$. In the same way, these sets determine $b$, the norm is given by the same formula, and every sequence of finite sets for which the sum is finite arises, now without any requirement of disjointness.

Given $x$, number the infinite set $\mathbb{N} \setminus (L_0(x) \cup \dots \cup L_{k-1}(x))$ in increasing order by $0, 1, 2, \dots$, and let $M_k$ be the set of numbers of the elements of $L_k(x)$. Then $|M_k| = |L_k(x)|$, so the sets $M_k$ define a point $\beta(x) \in B$ with $\lVert \beta(x) \rVert_2 = \lVert x \rVert_2$. The sets $L_0(x), L_1(x), \dots$ can be recovered one after another from $M_0, M_1, \dots$, and any sequence $(M_k)$ belonging to a point of $B$ arises. So $\beta$ is a bijection.

We claim that $x^{(m)} \to x$ in $E_c$ if and only if $\lVert x^{(m)} \rVert_2 \to \lVert x \rVert_2$ and, for each $k$, $L_k(x^{(m)}) = L_k(x)$ for all large $m$. Suppose first that $x^{(m)} \to x$. The norms converge. The value $1/(k+1)$ is isolated in $A$, so there is $\delta > 0$ such that $L_k(y) = L_k(x)$ whenever $\lVert y - x \rVert_2 < \delta$. Conversely, suppose that the norms converge and the levels stabilise. Each coordinate converges. This is clear if $x_i \ne 0$. If $x_i = 0$, then for every $K$ the index $i$ is outside $L_0(x^{(m)}), \dots, L_K(x^{(m)})$ for all large $m$, so $x^{(m)}_i < 1/(K+1)$. In $\ell^2$, convergence of coordinates and of norms implies convergence in norm.

The same criterion holds in $B$ with $M_k$ in place of $L_k$, by the same argument. The set $M_k$ depends only on $L_0(x), \dots, L_k(x)$, and $L_k(x)$ depends only on $M_0, \dots, M_k$. Hence $\beta$ and $\beta^{-1}$ preserve the stabilisation of levels, and they preserve norms, so both are continuous. $\blacksquare$
