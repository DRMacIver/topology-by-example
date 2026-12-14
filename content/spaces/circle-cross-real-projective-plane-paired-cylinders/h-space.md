---
value: false
status: lean
lean: TopologyByExample.Wild.PTubeP.hspace
---
Write $Y$ for the union, $i:X\to Y$ for the inclusion $x\mapsto(x,0)$ and $r:Y\to X$ for the retraction that collapses each cylinder to its marked point and then projects the prism onto $X$. Suppose $Y$ has a multiplication $\mu$ with homotopy unit $e$, and put $q=r(e)$.

*A pointed homotopy section.* The fibre $r^{-1}(q)$ is the segment $\{q\}\times[0,1]$, with the two cylinders attached at its ends when $q=a$. The cylinders are contractible, so in either case the fibre is path connected and there is a path $\gamma$ in $r^{-1}(q)$ from $i(q)$ to $e$. The product $X$ is homogeneous, so some homeomorphism $\varphi$ of $X$ takes a vertex $v$ of a finite CW structure on $X$ to $q$. Put $\rho=\varphi^{-1}\circ r$, so that $\rho(e)=v$ and $\rho\circ i\circ\varphi=\mathrm{id}_X$. As $\{v\}$ is a subcomplex, the homotopy extension property extends $\gamma$ to a homotopy $J_t:X\to Y$ with $J_0=i\circ\varphi$ and $J_t(v)=\gamma(t)$. Put $j=J_1$, so that $j(v)=e$. Since $\rho(\gamma(t))=v$ for every $t$, the maps $\rho\circ J_t$ form a homotopy from $\mathrm{id}_X$ to $\rho\circ j$ relative to $\{v\}$.

*A multiplication on $X$.* Define $\nu(x,y)=\rho(\mu(j(x),j(y)))$. Then $\nu(v,v)=\rho(\mu(e,e))=v$. The left unit homotopy of $\mu$ is relative to $\{e\}$; applying $\rho$ to it at the points $j(y)$ gives a homotopy from $y\mapsto\nu(v,y)$ to $\rho\circ j$ relative to $\{v\}$, which the homotopy above continues to $\mathrm{id}_X$. The right unit is treated in the same way, so $\nu$ is a multiplication on $X$ with homotopy unit $v$.

*Restriction to the second factor.* Write $X=S^1\times F$, where $F$ is the real projective plane, and $v=(c,b)$. Then $(x,y)\mapsto\pi_F\,\nu((c,x),(c,y))$ is a multiplication on $F$ with homotopy unit $b$: its unit homotopies are those of $\nu$, restricted to $\{c\}\times F$ and followed by the projection $\pi_F$. This contradicts the [absence of such a multiplication on the real projective plane](../real-projective-plane/h-space.md). $\blacksquare$
