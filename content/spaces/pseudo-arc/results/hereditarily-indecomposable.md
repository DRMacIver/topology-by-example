---
name: Hereditary indecomposability
status: lean
lean: TopologyByExample.PseudoArcConstruction.hereditarily_indecomposable
---
## Statement

Every subcontinuum of $P$ is indecomposable. More strongly, any two intersecting
subcontinua of $P$ are nested.

## Proof

We first establish a *crossing property* of finite open chains: if a connected
subset $S$ is covered by a finite open chain $(U_0, \dots, U_m)$ and meets both
$U_a$ and $U_b$ ($a \le b$), then $S$ meets $U_c$ for every $a \le c \le b$.
Otherwise, if $S$ missed some $U_c$ with $a < c < b$, the open sets
$\bigcup_{r < c} U_r$ and $\bigcup_{r > c} U_r$ would be disjoint (since
nonadjacent links are disjoint) and would separate $S$.

*Nesting of intersecting subcontinua.* Suppose for contradiction that $A$ and
$B$ are intersecting subcontinua of $P$ that are not nested, and choose
$x \in A \setminus B$ and $y \in B \setminus A$. Since $A$ and $B$ are compact
in $\mathbb{R}^2$, the distances $\delta_A = \inf\{d(x, b) : b \in B\}$ and
$\delta_B = \inf\{d(y, a) : a \in A\}$ are positive. Choose a stage $n \ge 1$
whose metric crookedness bound $\rho = 1/(n + 1)$ is less than
$\min\{\delta_A, \delta_B\}$, and let $D = C_n$. Choose links $D_i$ containing
$x$ and $D_j$ containing $y$; exchanging the roles of $(A, x)$ and $(B, y)$ if
necessary, assume $i \le j$.

By metric crookedness, there exist indices $i \le k \le l \le j$ such that
$d(u, v) < \rho$ for all $u \in D_k$, $v \in D_j$, and $d(u, v) < \rho$ for all
$u \in D_l$, $v \in D_i$. Pick $z \in A \cap B$ and choose a link $D_r$
containing $z$:

- If $k \le r$, then $i \le k \le r$ and $A$ meets $D_i$ (at $x$) and $D_r$ (at
  $z$), so by the crossing property $A$ contains some point $a \in D_k$. Since
  $y \in D_j$, we get $d(a, y) < \rho < \delta_B$, contradicting the definition
  of $\delta_B$.
- If $r < k$, then $r < k \le l \le j$ and $B$ meets $D_r$ (at $z$) and $D_j$
  (at $y$), so by the crossing property $B$ contains some point $b \in D_l$.
  Since $x \in D_i$, we get $d(b, x) < \rho < \delta_A$, contradicting the
  definition of $\delta_A$.

Hence $A \subseteq B$ or $B \subseteq A$.

*Hereditary indecomposability.* Let $S \subseteq P$ be a subcontinuum and
suppose $S = A \cup B$ where $A$ and $B$ are compact connected (possibly empty)
subsets of $S$. If $A \cap B \ne \emptyset$, then $A$ and $B$ are intersecting
subcontinua of $P$, so nesting gives $A \subseteq B$ or $B \subseteq A$, and
hence $S = B$ or $S = A$. If $A \cap B = \emptyset$, then connectedness of $S$
and closedness of $A$ and $B$ force one of $A$ and $B$ to be empty, so again
$S = B$ or $S = A$. $\blacksquare$
