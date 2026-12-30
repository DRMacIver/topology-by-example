---
name: 'Pushing a resolved prism off its axis'
kind: general
concerns:
  properties: [weakly-contractible, contractible]
status: lean
lean: TopologyByExample.LuzinResolution.Correction.push_map
---
## Statement

Let $S\subseteq E$ be countable in the
[resolved prism](resolved-prism.md) $X_E$. There are maps
$P_s:X_E\to X_E$, $0\le s\le1$, with $P_0$ the identity and
$P_s$ a continuous retraction onto the slab $v\ge s^2$ for $s>0$.

If $f:M\to X_E$ is continuous and its image meets exceptional fibres
only over $S$, then $(s,m)\mapsto P_s(f(m))$ is continuous.
For arbitrary starting points, the projected motion and each
coordinate $z_x$ with $x\in S$ are jointly continuous even at $s=0$.

## Proof

Choose a [correction function](resolved-prism-correction.md) $A$
for $S$. Write $(t,u,v)$ for the projection of $p$. For $s>0$ set
$\delta=\max\{0,s^2-v\}$ and lift

$$
(t,\ u+\delta A(s,p),\ v+\delta).
$$

This lies in the prism since $|u|\le v$ and $|A|\le1$. The lift is
unique and continuous at positive times. The map fixes the slab
pointwise and takes values there. The bound $0\le\delta\le s^2$
gives joint continuity of the projection at zero.

For $x\in S$ subtract the two defining equations to get

$$
(v+\delta+|t-x|)(z_x(P_s(p))-z_x(p))
=\delta(A(s,p)-z_x(p)).
$$

At sufficiently small positive times the right hand side vanishes
when $|t-x|\le s$. Otherwise its absolute value is at most $2s^2$
and the coefficient on the left exceeds $s$. Hence
$|z_x(P_s(p))-z_x(p)|\le2s$ uniformly in $p$ for small $s$.

At an initial point $f(m)$ the projection and these selected
coordinates suffice to [test convergence](resolved-prism.md).
This proves continuity of the stated motion. $\blacksquare$
