---
value: false
status: lean
lean: TopologyByExample.NewHelperBaseMainClosures.vanMillPolStationary_not_completelyMetrizable
---
Suppose $X(B)$ admits a compatible complete metric $d$. For each $n \in \mathbb{N}$, let $U_n \subseteq \omega_1^{\mathbb{N}}$ be the union of all finite cylinders whose trace on $X(B)$ is $d$-bounded of $d$-diameter less than $1/(n+1)$. Each $U_n$ is open and contains $X(B)$, so its trace on $X(\omega_1 \setminus B)$ is open and dense in $X(\omega_1 \setminus B)$ because both $B$ and $\omega_1 \setminus B$ are unbounded in $\omega_1$. Since $X(\omega_1 \setminus B)$ is Baire and nonempty, there is $y \in X(\omega_1 \setminus B) \cap \bigcap_n U_n$. Picking points $x_n \in X(B)$ matching increasingly long prefixes of $y$ inside witnessing cylinders yields a $d$-Cauchy sequence in $X(B)$ converging in $\omega_1^{\mathbb{N}}$ to $y$. Completeness of $d$ forces its limit $z \in X(B)$ to equal $y$, contradicting $y \in X(\omega_1 \setminus B)$. $\blacksquare$
