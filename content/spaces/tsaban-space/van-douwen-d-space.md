---
value: false
status: lean
lean: TopologyByExample.TsabanSpace.not_vanDouwenDSpace
lean_proof: TopologyByExample.TsabanSpace.not_vanDouwenDSpace required_pos_ch
---
## Proof

Each point $x_\alpha$ is supported below $\alpha$, so the clopen set $N(x_\alpha)$ of points of
$X$ whose $\alpha$-th coordinate is $0$ contains $x_\alpha$. Let $D \subseteq X$ be closed and
discrete. Since $X$ is Lindelöf, $D$ is countable, say $D = \{x_\alpha : \alpha \in I\}$ with $I$
countable. We find a point $y \in X$ whose coordinates in $I$ are all $1$; then $y$ lies in no
$N(d)$ with $d \in D$, so no closed discrete set covers $X$ with this neighbourhood assignment.

Choose $\alpha$ above every element of $I$. At every stage $\beta < \alpha$ at which $O_\beta$ is
formed from $F_\beta$, the defining sequence of tuples of $F_\beta$ carries points of $X$
converging to points of $X$; as $D$ is closed and discrete and the tuples are disjoint, only
finitely many of these tuples meet $I$. So infinitely many tuples of $F_\beta$ avoid $I$. There
are countably many such stages, and for each of them finitely many patterns, so a point $y$
supported below $\alpha$ can be chosen with $y = 1$ on $I$ and, for every such stage $\beta$ and
every pattern $b$, lying in a cylinder $[b, s]$ with $s \in F_\beta$ disjoint from $I$. Then
$y \in G_\alpha \cap 2^\alpha$. The point $y$ is countably supported, so $y = q_\gamma$ for some
$\gamma \ge \alpha$, and then $x_\gamma = y$. $\blacksquare$
