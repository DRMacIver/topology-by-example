---
value: true
status: lean
lean: TopologyByExample.ModifiedFort.frechetUrysohnSpace
---
Let $z$ be a point in the closure of a set $A$. We find a sequence in $A$ converging to $z$. If
$z \in A$, the constant sequence will do. Suppose that $z \notin A$. If $z$ is a real, then
$\{z\}$ is an open set containing $z$, which must meet $A$, so $z \in A$, which is not the case.
So $z$ is a new point $\infty_i$.

The set $A \cap \mathbb{R}$ is infinite. Otherwise $\{\infty_i\} \cup (\mathbb{R} \setminus A)$
would be an open set, since it contains $\infty_i$ and all but finitely many reals; it contains
$z$ and misses $A$, since $\infty_i \notin A$, which contradicts $z \in \overline{A}$. So there is
an injective sequence $(x_n)$ in $A \cap \mathbb{R}$, and it converges to $\infty_i$ by the result
that [every injective sequence converges to both new points](results/injective-sequences-converge.md).
$\blacksquare$
