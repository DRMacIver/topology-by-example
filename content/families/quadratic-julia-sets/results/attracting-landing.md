---
name: 'Local connectedness in the attracting locus'
status: lean
lean: TopologyByExample.locallyConnectedSpace_juliaSet_of_attracting
order: 11
when: [attracting]
---
## Statement

If $f_c$ has an attracting cycle, $J_c$ is locally connected.

## Proof

The cycle attracts the critical point by Fatou's theorem. The closure
of the critical orbit therefore lies in $\operatorname{int}K_c$. In particular
$c\in M$ and there is a fixed radius $r>0$ such that every disc of radius $r$
centred on $J_c$ misses all critical values of all iterates.

*Expansion.* Every branch of $f_c^{-n}$ on one of these discs has derivative
at the centre tending to zero uniformly as $n\to\infty$. Otherwise take
a sequence of contrary branches, passing to a convergent subsequence of
centres. On a smaller common disc the branches are uniformly bounded by
the escape estimate. By Montel we can take a locally uniform limit $g$.
The escape rate $G$ vanishes on $K_c$, is positive outside, and satisfies
$G(f_c(z))=2G(z)$. Thus $g$ takes values in $K_c$. At an exterior point
of the common disc the images all lie outside $K_c$, so the limit there
is on $J_c$. The open mapping theorem forces $g$ to be constant.
Convergence of derivatives contradicts our choice of branches.

Consequently some iterate $F=f_c^m$ has $|F'|>1$ throughout $J_c$.
By compactness, $F$ increases sufficiently short distances in a neighbourhood
of $J_c$ by a uniform factor $\lambda>1$.

*Landing.* Use the inverse Böttcher coordinate $\Phi$ from the exterior
of the unit disc onto the exterior of $K_c$. In the coordinates
$z(t,u)=\Phi(e^t u)$, with $t>0$ and $|u|=1$, we have
$F(z(t,u))=z(dt,u^d)$ for $d=2^m$. The rays lie uniformly near $J_c$
for small $t$ since $G(z(t,u))=t$ and $G$ has compact sublevel sets.
Fix a small $s>0$ and subdivide the ray segments $s/d\le t\le s$ into
a uniformly bounded number of pieces shorter in diameter than the expansion
scale, by uniform continuity. Each connected pullback along a ray is still
within that scale, since otherwise a pair at the threshold distance would
have images even farther apart. Each step thus contracts diameters by a
factor at most $1/\lambda$. Summing the geometric bounds over the successive
segments proves uniform radial convergence. The resulting continuous
extension maps the circle onto $J_c$, giving local connectedness. $\blacksquare$
