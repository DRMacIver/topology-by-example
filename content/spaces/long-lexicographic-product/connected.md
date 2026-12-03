---
value: true
status: lean
lean: instance
---
## Proof

*Density of the order on $L$.* Given $(\alpha, x) < (\beta, y)$ in $L$, if $\alpha < \beta$, choose $z \in K$ with $x < z < M$ (using density of $K$); then $z \in B$ and $(\alpha, x) < (\alpha, z) < (\beta, y)$. If $\alpha = \beta$, then $x < y < M$, so density of $K$ yields $z \in B$ with $x < z < y$, giving $(\alpha, x) < (\alpha, z) < (\alpha, y)$.

*Conditional completeness of $L$.* Let $A \subseteq L$ be nonempty and bounded above, and let $\beta < \omega_1$ be the supremum of the first coordinates of elements of $A$. If no point of $A$ lies in the $\beta$-th block, then $(\beta, m)$ is the least upper bound of $A$. Otherwise, let $S = \{x \in B : (\beta, x) \in A\}$ and let $s$ be the supremum of $S$ in the complete linear order $K$. If $s < M$, then $s \in B$ and $(\beta, s)$ is the least upper bound of $A$; if $s = M$, then $(\beta + 1, m)$ is the least upper bound of $A$.

Thus $L$ is a densely ordered conditionally complete linear order, hence connected. Adjoining the greatest element $\infty$ makes $L^*$ a densely ordered complete linear order (any subset of $L^*$ with no upper bound in $L$ has supremum $\infty$), which is likewise connected. Therefore their product $L \times L^*$ is connected. $\blacksquare$
