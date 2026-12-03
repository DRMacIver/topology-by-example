---
name: Locally finite open families in pseudocompact spaces
kind: general
status: lean
lean: TopologyByExample.finite_nonempty_locallyFinite_open
---
## Statement

Let $X$ be [completely regular](../properties/completely-regular.md) and
[pseudocompact](../properties/pseudocompact.md), and let $(U_j)_{j \in J}$ be a
locally finite indexed family of open subsets of $X$. Then only finitely many
indices $j \in J$ satisfy $U_j \ne \emptyset$.

## Proof

Suppose for contradiction that infinitely many indices $j \in J$ have
$U_j \ne \emptyset$. Choose a sequence of distinct indices $j_0, j_1, \dots \in J$
and points $x_n \in U_{j_n}$ for each $n \in \mathbb{N}$. Because $X$ is
completely regular, for each $n$ there is a continuous function
$g_n : X \to I$ with $g_n(x_n) = 0$ and $g_n = 1$ outside $U_{j_n}$. Define
$f_n : X \to \mathbb{R}$ by $f_n(x) = n(1 - g_n(x))$, so $f_n$ is continuous,
$f_n \ge 0$, $f_n(x_n) = n$, and $f_n(x) = 0$ for all $x \notin U_{j_n}$.

Because the family $(U_{j_n})_{n \in \mathbb{N}}$ is locally finite, every
point $x \in X$ has an open neighbourhood meeting only finitely many $U_{j_n}$,
on which all but finitely many $f_n$ vanish identically. Hence the pointwise
sum $F(x) = \sum_{n \in \mathbb{N}} f_n(x)$ is well-defined and continuous on
$X$. Since every summand is nonnegative, $F(x_n) \ge f_n(x_n) = n$ for all
$n \in \mathbb{N}$, so $F$ is unbounded, contradicting pseudocompactness of $X$.
$\blacksquare$
