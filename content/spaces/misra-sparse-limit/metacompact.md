---
value: true
status: lean
lean: instance
---
## Proof

Let $\mathcal{U}$ be an open cover of $X_\omega$, and for each $z \in X_\omega$ choose $U_z \in \mathcal{U}$ containing $z$. We construct a point-finite open refinement from open pieces assigned at the finite stages.

*Stage $0$.* In $X_0 = E_0$, assign the whole space $X_0$ to each apex $a$ and $b$, the row $R_\alpha$ to each row point $c_\alpha$, and the singleton $\{x\}$ to each cell $x$. Every piece is open in $X_0$, contains its assigned point, and the indexed family is point-finite: each point of $X_0$ lies in at most four pieces (the two apex pieces, its own row $R_\alpha$, and its cell singleton).

*Positive stages.* In $X_{n+1}$ ($n \in \mathbb{N}$), for each newly attached copy of $E_0$ and each non-apex point of that copy, assign the image of $R_\alpha$ to each row point $c_\alpha$ and the image of $\{x\}$ to each cell $x$. Each piece avoids both apices of its copy, so its preimage in $X_n$ and in every other copy is empty; hence it is open in $X_{n+1}$ and disjoint from $i_n(X_n)$. Distinct copies have disjoint non-apex sets, so these pieces form a point-finite indexed family in $X_{n+1}$.

*Extension to $X_\omega$.* For each stage $n$ and each piece $P \subseteq X_n$ assigned to a point $x \in X_n$, let $\widetilde{P} \subseteq X_\omega$ be its [tail extension](results/closed-stages.md), which is open in $X_\omega$ with $j_n^{-1}(\widetilde{P}) = P$. For each fixed $n$, tail extension preserves point-finiteness: at any attachment step $k \ge n$, an old point retains its index set, and a non-apex point in a newly attached copy belongs to an extended piece only if at least one of its two attachment endpoints belongs to the piece at stage $k$, so its index set lies in the union of two finite sets; on stages $k < n$, pulling back along bonding maps also preserves point-finiteness.

Moreover, if $z = j_m(y)$ for some $y \in X_m$ and $P$ is a piece introduced at stage $n > m$, then pushing $y$ forward to stage $n$ lands in $i_{n-1}(X_{n-1})$, which is disjoint from $P$, so $z \notin \widetilde{P}$. Each $z \in X_\omega$ therefore belongs to extended pieces from at most finitely many stages $n \le m$, and to only finitely many pieces from each such stage. Thus the combined family of all extended pieces $\widetilde{P}$ is point-finite.

*Refinement.* Intersect each extended piece $\widetilde{P}$ (assigned to $x \in X_n$) with $U_{j_n(x)}$. These intersections are open, refine $\mathcal{U}$, and remain point-finite. They cover $X_\omega$: every point $z \in X_\omega$ can be represented at the least stage $n$ with $z \in j_n(X_n)$, either as a point of $X_0$ (if $n = 0$) or as the image of a non-apex point of a newly attached copy in $X_n$ (if $n > 0$), and $z$ belongs to the extended piece assigned to that representative and to $U_z$. $\blacksquare$
