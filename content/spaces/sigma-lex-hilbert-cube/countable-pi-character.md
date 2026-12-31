---
value: false
status: lean
lean: TopologyByExample.SigmaLexHilbertCube.not_countablePiCharacter
---
Suppose for contradiction that $X$ has countable $\pi$-character, and let $\mathcal{B}$ be a countable local $\pi$-base at $0_X$. Each $V \in \mathcal{B}$ is a nonempty open subset of $X$, so we may pick a point $y_V \in V$ and a finite set $F_V \subseteq \mathbb{R}$ such that every $z \in X$ agreeing with $y_V$ on $F_V$ belongs to $V$. Because $\mathcal{B}$ is countable, the union $\bigcup_{V \in \mathcal{B}} F_V$ is countable, so we may choose $r_0 \in \mathbb{R} \setminus \bigcup_{V \in \mathcal{B}} F_V$.

Pick $q \in K$ with $q \ne 0_K$. The set $U = \{f \in X : f(r_0) \ne q\}$ is an open neighbourhood of $0_X$ because $K$ is Hausdorff. Since $\mathcal{B}$ is a local $\pi$-base at $0_X$, there is some $V \in \mathcal{B}$ with $V \subseteq U$. Modifying $y_V$ by setting its $r_0$-coordinate to $q$ produces a point $z \in X$ (adding at most one point to the support of $y_V$) that agrees with $y_V$ on $F_V$ (since $r_0 \notin F_V$), hence lies in $V \subseteq U$, contradicting $z(r_0) = q$. $\blacksquare$
