---
name: Open and closed sets contain whole segments
status: lean
lean: TopologyByExample.PuncturedKnasterKuratowskiFan.exists_isClopen_iff
order: 1
---
## Statement

For points $x = (u, v)$ of $K^*$ write $c(x) = (u - v)/(1 - 2v)$, the point of $C$ with
$x \in L(c(x))$. Two points $x, x'$ of $K^*$ satisfy: some set open and closed in $K^*$ contains $x$
but not $x'$, if and only if $c(x) \ne c(x')$, that is, if and only if $x$ and $x'$ lie on
different segments.

## Proof

Through the homeomorphism $\ell \colon P \to K^*$ (see the definition), the point $x$ corresponds
to $(c(x), v)$. So it suffices to show, for $a = (c, y_1)$ and $b = (c', y_2)$ in $P$: some set
open and closed in $P$ contains $a$ but not $b$ if and only if $c \ne c'$.

*If $c \ne c'$.* Since
[$C$ contains no interval with more than one point](../../knaster-kuratowski-fan/results/endpoints.md),
there is $t \notin C$ strictly between $c$ and $c'$. The set $\{(d, y) \in P : d < t\}$ is open in
$P$, and so is its complement $\{(d, y) \in P : d > t\}$, since no point of $P$ has first coordinate
$t$. One of the two contains $a$ and not $b$.

*If $c = c'$.* Suppose, for a contradiction, that $A \subseteq P$ is open and closed in $P$ with
$a \in A$ and $b \notin A$, and let $B = P \setminus A$. Then $a \ne b$, so $y_1 \ne y_2$; write
$I = [\min(y_1, y_2), \max(y_1, y_2)]$, an interval with more than one point contained in
$[0, \tfrac12)$. Write $\overline{A}$ and $\overline{B}$ for
the closures in the plane and $Z = \overline{A} \cap \overline{B}$. Let $U$ and $W$ be open sets of
the plane with $U \cap P = A$ and $W \cap P = B$. Let $T = C \times [0, \tfrac12)$.

*Claim 1: no point of $P$ lies in $Z$.* A point of $A$ lies in the open set $U$, which does not
meet $B$, so it is not in $\overline{B}$; likewise a point of $B$ lies in $W$, which does not meet
$A$, so it is not in $\overline{A}$.

*Claim 2: $P$ is dense in $T$, so $T \subseteq \overline{A} \cup \overline{B}$ and
$U \cap T \subseteq \overline{A}$, $W \cap T \subseteq \overline{B}$.* Near $(d, y) \in T$ there are
points $(e, r)$ with $e \in E$
[as close to $d$ as we like](../../knaster-kuratowski-fan/results/endpoints.md) and $r$ a rational
in $(y, \tfrac12)$ close to $y$, and these lie in $P$. So
$T \subseteq \overline{P} = \overline{A} \cup \overline{B}$. A point of $U \cap T$ has
neighbourhoods inside $U$, each of which meets $P$ in a point of $U \cap P = A$; so it lies in
$\overline{A}$. Likewise $W \cap T \subseteq \overline{B}$.

*Claim 3: there is $\varepsilon > 0$ such that for every $d \in C$ with $|d - c| < \varepsilon$
there is $y \in I$ with $(d, y) \in Z$, and $y$ is rational if $d \in F$.* Choose
$\varepsilon > 0$ with the discs of radius $\varepsilon$ about $a$ and $b$ contained in $U$ and $W$
respectively. For such $d$ the points $(d, y_1)$ and $(d, y_2)$ lie in $T$ and in these discs, so
$(d, y_1) \in \overline{A}$ and $(d, y_2) \in \overline{B}$ by Claim 2. The vertical segment
$S = \{d\} \times I$ lies in $T$, hence in the union of the closed
sets $\overline{A}$ and $\overline{B}$, and meets both. Since $S$ is connected, it meets
$\overline{A} \cap \overline{B} = Z$ in a point $(d, y)$. If $d \in F$ and $y$ were irrational, then
$(d, y)$ would be a point of $P$ in $Z$, against Claim 1.

*Claim 4: a contradiction.* For each rational $r \in I$ let
$Z_r = \{d \in C : (d, r) \in Z\}$, a closed subset of $C$, and let
$V = \{d \in C : |d - c| < \varepsilon\}$, a nonempty open subset of $C$ (it contains $c$). By
Claim 3, $C$ is the union of the countably many closed sets $C \setminus V$, the sets $Z_r$ and the
singletons $\{e\}$, $e \in E$ ([$E$ is countable](../../knaster-kuratowski-fan/results/endpoints.md)).
The space $C$ is compact and Hausdorff, so it is a
[Baire space](../../../theorems/regular-weakly-locally-compact-implies-baire.md), and the union of the
interiors of these sets is dense in $C$; so it meets $V$. The interior of $C \setminus V$ does not
meet $V$. A singleton $\{e\}$ has empty interior in $C$, since
[no point of $C$ is isolated](../../knaster-kuratowski-fan/results/endpoints.md). So for some $r$
the interior of $Z_r$ meets $V$, in a nonempty open subset of $C$, which contains a point $e \in E$
since [every point of $C$ is a limit of points of $E$](../../knaster-kuratowski-fan/results/endpoints.md).
Then $(e, r) \in Z$; but $e \in E$, $r$ is rational and $r \in I \subseteq [0, \tfrac12)$, so $(e, r) \in P$,
against Claim 1. $\blacksquare$
