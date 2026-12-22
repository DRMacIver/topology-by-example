---
value: true
status: lean
lean: TopologyByExample.LinedWings.compactOpen
---
## Proof

*Claim: every neighbourhood $V$ of a point $x$ contains an open neighbourhood $B$ of $x$ for which there is a finite set $F$ of isolated points such that every homeomorphism $\varphi$ of $X$ fixing $F$ pointwise satisfies $\varphi(B)=B$.*

* If $x$ is isolated, take $B=F=\{x\}$.
* If $x$ is $\ell_{a,n}$, take $B=U_{a,n}$ and $F=\{t_{a,n}\}$. The point $\ell_{a,n}$ is the greatest of the points strictly below $t_{a,n}$. If $x=s_a$, choose $n$ with $U_{a,n}\subseteq V$ and take the same $B$ and $F$.
* If $x\in P$ is not isolated, take $B=N(x)$. Let $F$ be $\{a_i,b_i\}$ for $x=x_i$, $\{a_i,c_i\}$ for $x=y_i$, $\{b_i,c_i\}$ for $x=e_i$, and $\{a_i,a_j\}$ with $i\ne j$ for $x=h$. In each case $x$ is the greatest of the points strictly below all elements of $F$.

In the last two cases $B$ is the least neighbourhood of the greatest point named there. A homeomorphism preserves $\le$, so if it fixes $F$ pointwise, it fixes this greatest point and maps its least neighbourhood onto itself. This proves the claim.

Every point has a neighbourhood base of compact sets, namely members of $\mathcal B$, so composition is continuous in the compact-open topology. We show that inversion is continuous. Let $f$ be a homeomorphism, $K$ compact and $V$ open with $f^{-1}(K)\subseteq V$. For $z\in K$ apply the claim to $x=f^{-1}(z)$ and $V$, and let $B_z$ and $F_z$ be the resulting sets. The homeomorphisms $g$ which agree with $f$ on $F_z$ form an open set in the compact-open topology, since the points of $F_z$ and of $f(F_z)$ are isolated and $F_z$ is finite. For such $g$ the homeomorphism $g^{-1}f$ fixes $F_z$ pointwise, so $g(B_z)=f(B_z)$ and $g^{-1}(f(B_z))\subseteq V$. The open sets $f(B_z)$ cover $K$. Choose finitely many of them which cover $K$. If $g$ agrees with $f$ on the corresponding finite sets $F_z$, then $g^{-1}(K)\subseteq V$. $\blacksquare$
