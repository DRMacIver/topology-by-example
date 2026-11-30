---
name: Collapsing a closed subset of a metrizable space gives a T₁, perfectly normal, paracompact space
kind: general
status: lean
lean: TopologyByExample.Collapse.metrizable_collapse
concerns:
  properties: [t1, perfectly-normal, paracompact, metrizable]
---
## Statement

Let $X$ be a [metrizable](../properties/metrizable.md) space and $A \subseteq X$ a closed set, and
let $X/A$ be the quotient space obtained by identifying all points of $A$ with each other (and no
other points). Then $X/A$ is [T₁](../properties/t1.md),
[perfectly normal](../properties/perfectly-normal.md) and
[paracompact](../properties/paracompact.md).

## Proof

Write $\pi : X \to X/A$ for the quotient map. Call a set $S \subseteq X$ *saturated* if it
contains $A$ whenever it meets $A$; then $\pi^{-1}(\pi(S)) = S$, so if $S$ is also open (or
closed) then $\pi(S)$ is open (or closed). Every preimage $\pi^{-1}(T)$ is saturated. If $F$ is
saturated, $A \setminus F$ is empty or all of $A$, hence closed.

*$\pi$ is closed.* If $F \subseteq X$ is closed, $\pi^{-1}(\pi(F))$ is $F$ when $F$ misses $A$
and $F \cup A$ otherwise; both are closed. In particular each point $\pi(x)$, the image of the
closed set $\{x\}$, is closed, and $X/A$ is T₁.

*Shrinking to saturated open sets.* Let $F = \pi^{-1}(T)$ and let $W \supseteq F$ be open. Then
$W' = W \setminus (A \setminus F)$ is open, contains $F$, and is saturated: if it meets $A$ at a
point $x$, then $x \in F$, so $A \subseteq F \subseteq W'$.

*Normality.* Disjoint closed sets $T_1, T_2$ of $X/A$ have disjoint closed preimages $F_1, F_2$;
as metrizable spaces are normal, they have disjoint open neighbourhoods $W_1, W_2$. Shrinking them
as above gives disjoint saturated open sets, whose images are disjoint open neighbourhoods of
$T_1$ and $T_2$.

*Closed sets are $G_\delta$.* If $T$ is closed in $X/A$, its preimage $F$ is closed in the
metrizable space $X$, so $F = \bigcap_n W_n$ with each $W_n$ open. Shrinking each $W_n$ to a
saturated open $W_n' \supseteq F$ still gives $F = \bigcap_n W_n'$, and then
$T = \bigcap_n \pi(W_n')$, an intersection of countably many open sets.

*Paracompactness.* Let $(U_i)_{i \in I}$ be an open cover of $X/A$. Metrizable spaces are
paracompact, so the cover $(\pi^{-1}(U_i))_i$ of $X$ has a locally finite open refinement
$(V_i)_i$ with $V_i \subseteq \pi^{-1}(U_i)$. If $A$ is empty, $\pi$ is a homeomorphism and
$(\pi(V_i))_i$ will do. Otherwise choose $i_0$ with $\pi(A) \in U_{i_0}$ and, by normality, an
open $O$ with $A \subseteq O \subseteq \overline{O} \subseteq \pi^{-1}(U_{i_0})$. Put
$W_{i_0} = U_{i_0}$ and $W_i = \pi(V_i \setminus \overline{O})$ for $i \ne i_0$; the sets
$V_i \setminus \overline{O}$ miss $A$, so are saturated and the $W_i$ are open, with
$W_i \subseteq U_i$. They cover: a point of $\overline{O}$ lies in $\pi^{-1}(U_{i_0})$, any other
point in some $V_i \setminus \overline{O}$. They are locally finite: the neighbourhood $\pi(O)$
of the collapsed point meets only $W_{i_0}$, and a point $\pi(x)$ with $x \notin A$ has an open
neighbourhood $N$ meeting only finitely many $V_i$, so the neighbourhood $\pi(N \setminus A)$
meets only finitely many $W_i$. $\blacksquare$
