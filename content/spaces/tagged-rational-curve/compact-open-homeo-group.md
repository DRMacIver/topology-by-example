---
value: true
status: lean
lean: TopologyByExample.TaggedRationalCurve.compactOpen
---
## Proof

*Claim 1: every homeomorphism $h$ of $X$ satisfies $h(N)=N$ and $h(\omega)=\omega$, and if $h$ fixes $c_{j,q}$, then $h(N_{j,q})=N_{j,q}$.* The point $\omega$ is the only point with the single neighbourhood $X$, so it is fixed. The set $N$ has no isolated points, and each point of $N$ lies in the closure of no other point's singleton. An isolated point is excluded by the first property. The points $\ell_x$ and $\omega$ are excluded by the second, as they lie in $\overline{\{d_x\}}$ for a suitable $x$. So $h(N)\subseteq N$, and the same argument for $h^{-1}$ gives equality. Finally, a point $x\in N$ belongs to $N_{j,q}$ if and only if some point other than $\omega$ lies in $\overline{\{x\}}\cap\overline{\{c_{j,q}\}}$. Indeed $\overline{\{x\}}$ is $\{x,\ell_x,\omega\}$ for $x\in N_1$ and $\{x,\omega\}$ for $x\in N_0$, and $\overline{\{c_{j,q}\}}$ consists of $c_{j,q}$, $\omega$ and the points $\ell_x$ with $x\in N_{j,q}$.

*Claim 2: every neighbourhood $V$ of a point $z\in X$ contains an open neighbourhood $B$ of $z$ for which there is a finite set $F$ of isolated points such that every homeomorphism $h$ of $X$ fixing $F$ pointwise satisfies $h(B)=B$.*

* If $z$ is isolated, take $B=F=\{z\}$. If $z=\omega$, take $B=X$ and $F=\varnothing$.
* Let $z\in N$. Take a box $B\subseteq V$ around $z$, given by the conditions $r_j<x_j<s_j$ for $j\in G$. For each $j\in G$ choose a rational number $m_j$ with $r_j<m_j<s_j$. Let $F$ consist of the points $c_{j,r_j}$, $c_{j,m_j}$ and $c_{j,s_j}$ for $j\in G$. Suppose that $h$ fixes these points. Let $j\in G$ and $P=\{x\in N:r_j<x_j<s_j\}$. This is a box, so it is [connected](locally-connected.md). Hence $\{h(x)_j:x\in P\}$ is an interval. By Claim 1, $h$ maps each of the sets $N_{j,r_j}$, $N_{j,m_j}$ and $N_{j,s_j}$ onto itself. The set $P$ contains the second and is disjoint from the other two. So the interval contains $m_j$, but neither $r_j$ nor $s_j$. Hence it is contained in $(r_j,s_j)$, and $h(P)\subseteq P$. The same holds for $h^{-1}$. Taking the intersection over all $j\in G$ gives $h(B)=B$.
* Let $z=\ell_x$. Choose a box $B_0$ around $x$ with $\{\ell_x,c(x),d_x\}\cup B_0\subseteq V$, and let $B$ be this set. Let $F$ consist of $c(x)$, $d_x$ and the finite set belonging to $B_0$ in the previous case. A homeomorphism fixing $d_x$ and $\omega$ fixes $\ell_x$, because $\overline{\{d_x\}}=\{d_x,\ell_x,\omega\}$. So $h(B)=B$.

*Consequence.* Let $f$ be a homeomorphism, let $U$ be open and let $f(z)\in U$. Apply Claim 2 to $z$ and $V=f^{-1}(U)$. If a homeomorphism $f'$ agrees with $f$ on $F$, then $f^{-1}f'$ fixes $F$ pointwise, so $f'(B)=f(B)\subseteq U$. For given $f$ and finite $F$ consisting of isolated points, the homeomorphisms which agree with $f$ on $F$ form an open set in the compact-open topology, because $\{p\}$ is compact and $\{f(p)\}$ is open for $p\in F$.

*Composition is continuous.* Let $K$ be compact, $U$ open and $f(g(K))\subseteq U$. For $z\in K$ apply Claim 2 to $z$ and $V=(fg)^{-1}(U)$ to obtain $B_z$ and $F_z$. If $g'$ agrees with $g$ on $F_z$ and $f'$ agrees with $f$ on the finite set $g(F_z)$ of isolated points, then $f'g'$ agrees with $fg$ on $F_z$, so $f'(g'(B_z))\subseteq U$. Finitely many sets $B_z$ cover $K$. So $f'(g'(K))\subseteq U$ for all $f'$ in a neighbourhood of $f$ and all $g'$ in a neighbourhood of $g$.

*Inversion is continuous.* Let $K$ be compact, $U$ open and $f^{-1}(K)\subseteq U$. For $y\in K$ apply Claim 2 to $z=f^{-1}(y)$ and $V=U$ to obtain $B_y$ and $F_y$. If $f'$ agrees with $f$ on $F_y$, then $f'(B_y)=f(B_y)$, so $f'^{-1}(f(B_y))\subseteq U$. Finitely many of the open sets $f(B_y)$ cover $K$. So $f'^{-1}(K)\subseteq U$ for all $f'$ in a neighbourhood of $f$. $\blacksquare$
