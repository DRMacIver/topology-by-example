---
value: true
status: lean
lean: TopologyByExample.LiphamAmalgam.AmalgamMichael.paracompactSpace
---
## Proof

Here $B$ is the Michael line, which is [paracompact](../michael-line/paracompact.md) and Hausdorff, and
$X$ is [Hausdorff](t2.md). Given an open cover of $X$, we find a locally finite open refinement. Since
$Y$ is metrizable, there are open sets $E_p \ni p$, $p \in P$, whose closures form a discrete family with
$\overline{E_p} \cap P = \{p\}$.

*Around $B$.* Cover $B$ by collars $C(U_b, V_b)$ with $U_b \subseteq E_{y_0}$, each inside a member of the
cover. Take a locally finite open refinement $(W_j)$ of $(V_b)$ in $B$, with $W_j \subseteq V_{b(j)}$. The
collars $G_j = C(U_{b(j)}, W_j)$ form a locally finite family.

*Around $K$.* For each $k \in K$ take a set $\pi^{-1}(U_k)$, with $k \in U_k \subseteq E_k$, inside a
member of the cover. These form a discrete family.

*The rest.* Shrink the sets $G_j$ and $\pi^{-1}(U_k)$ to open sets whose closures lie inside them and
which still cover $B \cup K$: shrink the cover $(W_j)$ of the paracompact Hausdorff, hence normal,
space $B$, and the sets $U_{b(j)}$ and $U_k$ in $Y$; the closure of a collar $C(U', W')$ with
$\overline{U'} \subseteq U_{b(j)}$ and $\overline{W'} \subseteq W_j$ lies in $G_j$. Each $\iota_b(Y \setminus P)$ is metrizable, hence paracompact, so it has a
locally finite open cover refining the given one; remove from its members the closure of the union of the
shrunken sets.

The three families together form an open cover refining the given one. It is locally finite: at a point
of $B \cup K$ a shrunken neighbourhood misses the third family, and a point of
$\iota_b(Y \setminus P)$ has a neighbourhood in that open set meeting only finitely many members.
$\blacksquare$
