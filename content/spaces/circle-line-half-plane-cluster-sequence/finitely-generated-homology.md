---
value: false
status: lean
lean: TopologyByExample.CircleLineHalfPlaneCluster.Space.not_finitelyGeneratedHomologySpace
---
For each $n \in \mathbb{Z}$, let $j_n : S^1 \to (E, \tau)$ be the continuous inclusion onto $C_n$
sending $1 \in S^1$ to $p_n$, and let $q_n : (E, \tau) \to S^1$ be the map sending $C_n$
homeomorphically onto $S^1$ with $p_n \mapsto 1$ and collapsing $E \setminus C_n$ to $1$. Since
$C_n$ and $\{p \in E : y \ge 0 \text{ or } |t - n| \ge 1/2\}$ are closed sets covering $E$ whose
intersection is $\{p_n\}$, where both formulas give $1$, $q_n$ is Euclidean-continuous; moreover, $q_n$ is constant $1$ on $D$, so $q_n$ is
$\tau$-continuous. By construction $q_n \circ j_n = \mathrm{id}_{S^1}$, while $q_n \circ j_m$ is
constant $1$ for $m \ne n$.

Pick a nonzero class $x_0 \in H_1(S^1; \mathbb{Z})$ (which exists by
[the circle's non-trivial first homology](../circle/trivial-first-homology.md)) and set
$c_n = (j_n)_*(x_0) \in H_1(E, \tau; \mathbb{Z})$. If $H_1(E, \tau; \mathbb{Z})$ were finitely
generated over the Noetherian ring $\mathbb{Z}$, then the submodule spanned by
$\{c_n : n \in \mathbb{Z}\}$ would be finitely generated, hence contained in the span of
$\{c_m : m \in F\}$ for some finite $F \subseteq \mathbb{Z}$. Choosing $n_0 \notin F$, the induced
map $(q_{n_0})_*$ vanishes on $c_m$ for every $m \in F$ (since $q_{n_0} \circ j_m$ is constant)
and therefore on $c_{n_0}$, contradicting $(q_{n_0})_*(c_{n_0}) = x_0 \ne 0$. $\blacksquare$
