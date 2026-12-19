---
name: Real functions detect uncountable separable metrizable images
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.countable_range_of_real_images
concerns: {properties: [separable, metrizable, countable, zero-dimensional, embeddable-in-real-line]}
---
## Statement

Suppose every continuous map from $X$ to the real line has countable
range. If $f:X\to Y$ is continuous, $Y$ is metrizable and $f[X]$ is
separable, then $f[X]$ is countable.

## Proof

Put $Z=f[X]$. Every continuous $g:Z\to\mathbb R$ has countable range,
since $g[Z]=(g\circ f)[X]$. Fix a compatible metric $d$ on $Z$.
For each $z\in Z$ the function $d(z,\cdot)$ takes only countably many
values. Thus there are arbitrarily small positive radii $r$ for which
the open ball $B(z,r)$ coincides with the closed ball of radius $r$.

These balls give a clopen base. The separable metrizable space $Z$
is second countable, so it [embeds in the real line](zero-dimensional-second-countable-t1-implies-embeddable-in-real-line.md).
The embedding has countable image. $\blacksquare$
