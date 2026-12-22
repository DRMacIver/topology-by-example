---
value: false
status: lean
lean: TopologyByExample.ColumnRefinementExamples.not_countablyMetacompact_cantorColumn
---
## Proof

Let $z_0, z_1, \dots$ be distinct points forming a dense subset of the Cantor set. For $n \in \mathbb{N}$ let $U_n = C \setminus \{d(z_k) : k > n\}$. The removed set is countable, hence small, and [small sets are closed and discrete](results/small-sets-closed-discrete.md). So $U_n$ is open in the refined topology. The sets $U_n$ cover $C$. Suppose that they have a point-finite open refinement $\mathcal{V}$ covering $C$. For each $V \in \mathcal{V}$ choose $m(V)$ with $V \subseteq U_{m(V)}$.

For each $k$ choose $V_k \in \mathcal{V}$ with $d(z_k) \in V_k$. Then $d(z_k) \in U_{m(V_k)}$, so $m(V_k) \ge k$. The point $d(z_k)$ lies in no column, so $V_k$ contains $U \setminus E$ for some open subset $U \ni d(z_k)$ of the Cantor set and some small set $E$. Put $W_k = d^{-1}(U)$ and $A_k = d^{-1}(E)$. Then $W_k$ is an open neighbourhood of $z_k$ in the Cantor set, $A_k$ is countable, and $d(z) \in V_k$ for every $z \in W_k \setminus A_k$.

For each $n$ the set $G_n = \bigcup_{k > n} W_k$ is open in the Cantor set. It contains $\{z_k : k > n\}$, which is dense since the Cantor set has no isolated points. By the Baire category theorem, applied to the sets $G_n$ and the complements of the points of the countable set $\bigcup_k A_k$, there is $z \in \bigcap_n G_n$ lying in no $A_k$. For every $n$ there is then $k > n$ with $z \in W_k \setminus A_k$, so $d(z) \in V_k$ and $m(V_k) \ge k > n$. Hence $m$ is unbounded on the members of $\mathcal{V}$ containing $d(z)$, which contradicts point-finiteness. $\blacksquare$
