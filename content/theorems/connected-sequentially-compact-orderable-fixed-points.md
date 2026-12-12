---
name: Sequentially compact connected linearly orderable spaces with at least two points have the fixed-point property
kind: implication
hypotheses: [connected, sequentially-compact, ~subsingleton, linearly-orderable]
conclusion: fixed-point-property
status: lean
lean: TopologyByExample.fixedPoint_of_linearlyOrderable
---
## Statement

Every connected sequentially compact linearly orderable space with at least
two points has the fixed-point property.

## Proof

Choose a compatible order and suppose that a continuous self-map $f$ has no
fixed point. The disjoint open sets where $x<f(x)$ and where $f(x)<x$ cover
the space, so one of them is empty by connectedness. Reversing the order
if necessary, assume $x<f(x)$ throughout.

Starting from any point, form the increasing sequence $x_{n+1}=f(x_n)$.
Choose a convergent subsequence $x_{n_k}\to y$. Then
$x_{n_k}\le f(x_{n_k})\le x_{n_{k+1}}$, and passing to the limit gives
$y\le f(y)\le y$, a contradiction. $\blacksquare$
