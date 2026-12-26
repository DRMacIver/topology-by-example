---
name: 'Coordinate homotopies'
status: lean
lean: TopologyByExample.OrbitRepetition.homotopic_iff
order: 11
---
## Statement

For any space $Y$, continuous maps $f,g:Y\to R(X)$ are homotopic if
and only if $p_i f$ and $p_i g$ are homotopic in $X$ for every $i$.

## Proof

*From the coordinate homotopies.* Let $H_i$ be a homotopy from
$p_i f$ to $p_i g$. Set
$$
 H(t,y)_i=H_i\bigl(\min\{1,(i+1)t\},y\bigr).
$$
At $t=0$ this gives $f(y)$. At every positive time all but finitely
many coordinates have already reached their values in $g(y)$, so the
tuple visits every orbit infinitely often. At $t=1$ it equals $g(y)$.
Each coordinate is continuous even at time zero, hence $H$ is continuous
into the product and into its subspace $R(X)$.

*To the coordinate homotopies.* Compose a homotopy with each $p_i$. $\blacksquare$
