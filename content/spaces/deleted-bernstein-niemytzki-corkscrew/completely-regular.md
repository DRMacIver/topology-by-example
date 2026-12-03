---
value: false
status: lean
lean: TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted.not_completelyRegularSpace
---
Because the [Bernstein–Niemytzki corkscrew](../bernstein-niemytzki-corkscrew/index.md) $X$ is [Hausdorff](../bernstein-niemytzki-corkscrew/t2.md), choose disjoint open neighbourhoods $U$ of $a^-$ and $V$ of $a^+$ in $X$. If $Y = X \setminus \{a^-\}$ were completely regular, there would be a continuous function $f : Y \to I$ with $f(a^+) = 0$ and $f(x) = 1$ for all $x \in Y \setminus V$.

Extend $f$ to $F : X \to I$ by setting $F(a^-) = 1$. Since $U$ is disjoint from $V$, $F$ takes the constant value $1$ on the open neighbourhood $U$ of $a^-$, so $F$ is continuous at $a^-$. On the open subspace $Y = X \setminus \{a^-\}$, $F$ coincides with the continuous function $f$, so $F$ is continuous on $X$. However, $F(a^+) = 0 \ne 1 = F(a^-)$, contradicting the fact that every continuous real-valued function on $X$ [takes the same value at both ends](../bernstein-niemytzki-corkscrew/results/ideal-values.md). $\blacksquare$
