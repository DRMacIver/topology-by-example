---
value: true
status: lean
lean: TopologyByExample.WalledQuadrant.closedRetracts
---
Let $\rho : W \to W$ be a continuous retraction onto $A \subseteq W$, and suppose for contradiction
that there exists $z \in \overline{A} \setminus A$. Then $z \ne \rho(z)$ (as $\rho(z) \in A$).

*No Hausdorff separation.* The points $z$ and $\rho(z)$ cannot have disjoint open neighbourhoods
$U$ and $V$: otherwise $U \cap \rho^{-1}(V)$ would be an open neighbourhood of $z$ meeting $A$ at
some point $a$, giving $a = \rho(a) \in U \cap V$. Since every point of $[0, \infty)^2$ is
Hausdorff-separated from every other point of $W$, neither $z$ nor $\rho(z)$ lies in
$[0, \infty)^2$. Hence $\{z, \rho(z)\} = \{c, r\}$.

*Case $z = c$ and $\rho(c) = r$.* Then $r = \rho(c) \in A$, so $\rho(r) = r$. By continuity at
$c$, there exists $N \in \mathbb{N}$ such that $\rho(U_N) \subseteq V_0$. Because
$c \in \overline{A} \setminus A$, the neighbourhood $U_N$ contains some point $a \in A \cap S_m$
with $m \ge N$. Then $a = \rho(a) \in V_0 \setminus \{r\}$, so $a \in T_n$ for some
$n \in \mathbb{N}$.

The complement $V_0 \setminus T_n = V_{n+1} \cup \bigcup_{k < n} T_k$ is open in $W$ and disjoint
from the open strip $T_n$. Since $S_m = (m + 1/2, m + 1) \times [0, \infty)$ is connected and
$\rho(S_m) \subseteq V_0$ meets $T_n$ at $a$, we must have $\rho(S_m) \subseteq T_n$. On the other
hand, since $\rho(r) = r$, continuity at $r$ yields $M \in \mathbb{N}$ with
$\rho(V_M) \subseteq V_{n+1}$. The point $(m + 3/4, M + 3/4)$ lies in $S_m \cap V_M$, so its image
under $\rho$ lies in $T_n \cap V_{n+1} = \emptyset$, a contradiction.

*Case $z = r$ and $\rho(r) = c$.* Exchanging the two coordinates and the two ends $c$ and $r$ is a
homeomorphism of $W$, reducing this case to the previous one. Therefore every retract of $W$ is
closed, so $W$ has [closed retracts](../../properties/closed-retracts.md). $\blacksquare$
