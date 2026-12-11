---
value: true
status: lean
lean: TopologyByExample.BellLadder.instNormalSpace
---
Let $F$ and $G$ be disjoint closed subsets of $X$. Write $\overline{F}$ and $\overline{G}$ for their closures in $K$.
The space $K$ is compact Hausdorff, so [normal](../../theorems/compact-t2-implies-normal.md). We show that
$\overline{F} \cap \overline{G} = \emptyset$. Then there are disjoint open sets $U, V \subseteq K$ with
$\overline{F} \subseteq U$ and $\overline{G} \subseteq V$, and $U \cap X$ and $V \cap X$ are disjoint open subsets of $X$
containing $F$ and $G$.

Suppose that $y \in \overline{F} \cap \overline{G}$. Since $F$ is closed in $X$, $\overline{F} \cap X = F$, and likewise for $G$. If
$y \in X$ then $y \in F \cap G = \emptyset$, which is impossible. So $y \in K \setminus X$, and every level is active for $y$ (by Fact 3, since the active levels of $y$ form an initial segment and $y$ is bounded at no level).

*Claim 1: if $H \subseteq X$ is closed in $X$, $y \in \overline{H}$ and $\beta < \omega_1$, then $y{\restriction}\alpha \in H$ for some $\alpha > \beta$.*
Level $\beta$ is active, so $y$ is positive at some $(\beta, s)$. Let $C$ be the set of points of $H$ positive at $(\beta, s)$.
It is closed in $X$, so it is countably compact, being a closed subspace of the [countably compact](countably-compact.md) space $X$. The map $z \mapsto f_z$
is a continuous map from $X$ to $\{0, 1\}^D$, a compact metrizable space, so the image $P$ of $C$ is countably compact,
as [the continuous image of a countably compact space](../../theorems/continuous-image-countably-compact.md). It is closed in
$\{0, 1\}^D$: if $p$ lies in the closure of $P$, choose $p_n \in P$ converging to $p$; this sequence has a cluster point in $P$, which
must be $p$. The set of points of $K$ positive at $(\beta, s)$ is an open neighbourhood of $y$, so $y \in \overline{C}$, and hence
$f_y \in \overline{P} = P$. Choose $z \in C$ with $f_z = f_y$. Let $\alpha$ be the least level not active for $z$; it exists
since $z$ is bounded at some level. We show that $z = y{\restriction}\alpha$. Both points agree on $D$. At levels $\ge \alpha$, $z$ has
coordinate $0$, as does $y{\restriction}\alpha$, because active levels of $z$ form an initial segment (Fact 3). At a level
$\delta < \alpha$ both $z$ and $y$ are active, and by Fact 3(3) the coordinate at $(\delta, s')$ of each is $1$ exactly
when $f_z = f_y$ has pattern $s'$ at level $\delta$, so they agree. Hence $z = y{\restriction}\alpha \in H$. Since $z$ is positive at
$(\beta, s)$, $\beta < \alpha$. This proves Claim 1.

*Claim 2: for a sequence of levels $\alpha_0 \le \alpha_1 \le \dots$ with supremum $\gamma$, the points $y{\restriction}\alpha_n$
converge to $y{\restriction}\gamma$.* A coordinate in $D$ is the same for all of them. At a coordinate $(\beta, t)$ with
$\beta < \gamma$ we have $\beta < \alpha_n$ for large $n$, so the coordinate equals that of $y$, which is that of
$y{\restriction}\gamma$. At $(\beta, t)$ with $\beta \ge \gamma$ every point has coordinate $0$.

Now apply Claim 1 alternately to $F$ and $G$. Choose $\alpha_0$ with $y{\restriction}\alpha_0 \in F$ (using $\beta = 0$), then
$\xi_0 > \alpha_0$ with $y{\restriction}\xi_0 \in G$, then $\alpha_1 > \xi_0$ with $y{\restriction}\alpha_1 \in F$, and so on. Then
$\alpha_0 < \xi_0 < \alpha_1 < \dots$ and the suprema $\gamma$ of $(\alpha_n)$ and of $(\xi_n)$ coincide, a countable ordinal. By
Claim 2, $y{\restriction}\gamma$ is the limit of points of $F$ and the limit of points of $G$. By Fact 4 it lies in $X$, and since $F$ and $G$ are
closed in $X$ it lies in $F \cap G$. This contradicts disjointness, so $\overline{F} \cap \overline{G} = \emptyset$. $\blacksquare$
