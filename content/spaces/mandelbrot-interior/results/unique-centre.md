---
name: 'One centre per component'
status: lean
lean: TopologyByExample.existsUnique_centre_of_mem_interior_mandelbrotSet
order: 5
---
## Statement

For each $c\in U$, its component in $U$ contains exactly one centre.

## Proof

By [attraction](attraction.md), the component has a multiplier chart, identifying
it bijectively with the open unit disc. Multiplier zero means that some derivative
along the cycle vanishes, so the cycle contains $0$. Conversely, if $0$ is periodic,
its orbit is attracting with multiplier zero. A quadratic has at most one attracting
cycle, since every attracting cycle attracts the critical point. Thus the centres in
the component are exactly the inverse images of zero under this bijection. $\blacksquare$
