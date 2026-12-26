---
name: "Binary cubes as retracts of the space of oscillating supports"
kind: general
concerns:
  spaces: [oscillating-supports]
  properties: [zero-dimensional, ultraparacompact]
status: lean
lean: TopologyByExample.OscillatingSupports.cube_section
---
## Statement

If $D$ is a nonempty closed discrete subspace of the
[space of oscillating supports](../spaces/oscillating-supports/index.md)
$X$, then $2^D$ is homeomorphic to a retract of $X$.

## Proof

Choose an admitted label $a(x)$ representing each $x\in X$.
Since $X$ is [Lindelöf](../spaces/oscillating-supports/hereditarily-lindelof.md),
$D$ is countable. Fix a countable ordinal $\alpha$ above the ranks
of all $a(z)$ for $z\in D$. The space $X$ is
[ultraparacompact](zero-dimensional-lindelof-implies-ultraparacompact.md),
so there is a [locally constant retraction](ultraparacompact-discrete-retract.md)
$g:X\to D$.

For $v\in 2^D$ construct a row of rank $\alpha$. For each earlier
admitted label $d$ put $z=g(x_d)$ and write
$$
i(v)(d)=
\begin{cases}
v(z)&r(d)=r(a(z)),\\
b_\alpha(d)&\text{otherwise}.
\end{cases}
$$
Use zero elsewhere. At a fixed earlier rank $x_d$ depends continuously
on the code of $d$, so $z$ is locally constant in that code. The
baseline bit is also locally constant there. Near any earlier point
$g$ is constant, so the changes to the baseline involve at most one
rank. Thus the row is admitted.

Each coordinate of $i$ is a constant or a coordinate projection.
Hence $i$ is continuous. The continuous map
$x\mapsto(x(a(z)))_{z\in D}$ is a left inverse, since $g(z)=z$. $\blacksquare$
