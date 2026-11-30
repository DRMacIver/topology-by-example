---
value: false
status: lean
lean: TopologyByExample.FranklinRajagopalan.not_normalSpace_prod_onePoint
---
We apply the theorem that
[a product is not normal when a map's graph cannot be separated from a horizontal line](../../theorems/graph-plank-not-normal.md),
with $e : X \to X^*$ the inclusion, which is continuous, and the point $\infty$, which
is not in its image; $X^*$ is [Hausdorff](t2.md). (The graph of $e$ is the diagonal
$\{(x, x) : x \in X\}$, and the line is $X \times \{\infty\}$.) Let $(N_x)_{x \in X}$ be
neighbourhoods of $\infty$ in $X^*$. We find a sequence $(u_n)$ in $X$ converging to a
point of $X$ with $u_{n+1} \in N_{u_n}$ for every $n$.

Each $N_x$ contains a set $\{\infty\} \cup (X \setminus K_x)$ with $K_x \subseteq X$
compact, by the definition of the one-point compactification. By the result that
[compact sets have bounded indices](../franklin-rajagopalan-space/results/compact-sets-bounded-indices.md),
there is an index $b_x$ such that every index $\beta > b_x$ lies outside $K_x$, and so in
$N_x$. Choose indices $c_0 < c_1 < c_2 < \cdots$, starting from any index $c_0$, with
$c_{n+1} > b_{c_n}$; this is possible since $\tau$ has no greatest element. Then
$c_{n+1} \in N_{c_n}$ for every $n$.

The sequence $(c_n)$ converges in $X$. By the theorem that
[every countable set of indices of a tower is bounded](../../theorems/tower-countable-sets-bounded.md),
the $c_n$ have an upper bound in $\tau$, and so a least upper bound $\lambda$. For a basic
neighbourhood $B(\gamma, \lambda, F)$ of $\lambda$, the element $\gamma < \lambda$ is not an
upper bound of the $c_n$, so $\gamma < c_{n_0}$ for some $n_0$, and then
$\gamma < c_n \le \lambda$ for every $n \ge n_0$, so that $c_n \in B(\gamma, \lambda, F)$.
So $c_n \to \lambda$, and the theorem applies with $u_n = c_n$. $\blacksquare$
