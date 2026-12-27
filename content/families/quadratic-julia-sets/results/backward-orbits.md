---
name: 'Every Julia point has dense backward orbit'
status: lean
lean: TopologyByExample.closure_backwardSaturation_eq_juliaSet
order: 26
---
## Statement

For $y\in J_c$ the closure of $\bigcup_{n\ge0}f_c^{-n}(\{y\})$
is exactly $J_c$.

## Proof

The set $K_c$ is completely invariant by the bounded orbit definition.
Since $f_c$ is continuous and open the same holds for $J_c$.
Thus the full backward orbit and its closure lie in $J_c$.

A singleton backward orbit would force $f_c^{-1}(\{y\})=\{y\}$,
so $c=y=0$. But $0$ is inside the unit disc and
[$J_0$ is its boundary](zero.md). Hence the orbit contains two distinct
values. If a disc around a Julia point missed the full backward orbit,
all iterates on it would omit those two values. Schottky's theorem
would give a uniform bound on a smaller disc since the orbit of the
centre is bounded. This contradicts the presence of escaping points
in every neighbourhood of a Julia point. $\blacksquare$
