---
value: false
status: lean
lean: TopologyByExample.NewHelperBaseMainClosures.vanMillPolCostationary_not_completelyMetrizable
---
Suppose $X(\omega_1 \setminus B)$ admits a compatible complete metric $d$. For each $n \in \mathbb{N}$, let $U_n \subseteq \omega_1^{\mathbb{N}}$ be the union of all finite cylinders whose trace on $X(\omega_1 \setminus B)$ is $d$-bounded of $d$-diameter less than $1/(n+1)$. Each $U_n$ is open and contains $X(\omega_1 \setminus B)$, so its trace on $X(B)$ is open and dense in $X(B)$ because both $\omega_1 \setminus B$ and $B$ are unbounded in $\omega_1$. Since $X(B)$ is Baire and nonempty, there is $y \in X(B) \cap \bigcap_n U_n$. Picking points $x_n \in X(\omega_1 \setminus B)$ matching increasingly long prefixes of $y$ inside witnessing cylinders yields a $d$-Cauchy sequence in $X(\omega_1 \setminus B)$ converging in $\omega_1^{\mathbb{N}}$ to $y$. Completeness of $d$ forces its limit $z \in X(\omega_1 \setminus B)$ to equal $y$, contradicting $y \in X(B)$. $\blacksquare$
