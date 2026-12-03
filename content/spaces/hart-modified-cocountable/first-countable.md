---
value: false
status: lean
lean: TopologyByExample.HartModifiedCocountable.not_firstCountableTopology
---
## Proof

Suppose $X$ were first countable. Then the [open subspace $Y$](results/open-cocountable-part.md) would be first countable, so a point $y_0 \in Y$ would have a countable neighbourhood base $\{U_n : n \in \mathbb{N}\}$ in $Y$. Since each $U_n$ is nonempty and open in the cocountable topology on $Y$, each $Y \setminus U_n$ is countable, so $\bigcup_{n \in \mathbb{N}} (Y \setminus U_n)$ is countable. Because $Y = \mathbb{R}$ is uncountable, there exists a point $y_1 \in \bigcap_{n \in \mathbb{N}} U_n$ with $y_1 \ne y_0$. Then $Y \setminus \{y_1\}$ is an open neighbourhood of $y_0$ in $Y$ containing no $U_n$, a contradiction. $\blacksquare$
