---
name: 'The closed critical orbit detects the boundary'
status: lean
lean: TopologyByExample.mem_frontier_mandelbrotSet_iff_intersects
order: 18
---
## Statement

For $c\in\mathbb C$ let $K_c$ consist of the $z$ with bounded orbit under $f_c$,
and put $J_c=\partial K_c$. Then
$$
c\in B\quad\Longleftrightarrow\quad
J_c\cap\overline{\{f_c^n(0):n\ge0\}}\ne\emptyset.
$$

## Proof

*Off the boundary.* If $c\notin M$, the orbit tends to infinity and consists of
escaping points, so its closure in the plane misses $K_c$.
For $c$ in the interior of $M$, the critical orbit
[converges to an attracting cycle](../../mandelbrot-interior/results/critical-limit.md).
Every point of the orbit and every limit point belongs to the open basin of that cycle,
contained in the interior of $K_c$.

*On the boundary.* Suppose the closed critical orbit misses $J_c$. The expansion
criterion for polynomials with postcritical set disjoint from the Julia set gives
an iterate with derivative of modulus greater than one everywhere on $J_c$.
Here $0$ is in $K_c$ and outside $J_c$, so it lies in the interior.
For this expanding iterate a thin collar of $J_c$ is mapped away from the boundary
on the inside. More precisely, near $J_c$ the distance to $J_c$ increases by a
uniform factor greater than one, by the local inverse estimate and complete invariance.
The compact part farther inside maps into the interior, at positive distance from $J_c$.
Removing a sufficiently thin open collar thus leaves a compact set containing zero
that maps strictly into its interior. This trapping property persists for nearby
parameters by continuity, giving $c\in\operatorname{int}M$, a contradiction. $\blacksquare$
