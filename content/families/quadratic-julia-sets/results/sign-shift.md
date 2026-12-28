---
name: 'The sign shift and quadratic iteration'
status: lean
lean: TopologyByExample.quadraticMap_realJuliaPoint
order: 51
---
## Statement

For $b\le -2$ and the [sign coding](sign-coding.md), write
$\sigma(s)_n=s_{n+1}$. Then $f_b(\pi_b(s))=\pi_b(\sigma(s))$.

## Proof

After the first iterate all the sign inequalities are precisely the
ones specified by $\sigma(s)$. The orbit is still bounded, so
[uniqueness](../../filled-quadratic-julia-sets/results/sign-separation.md)
identifies its starting point. $\blacksquare$
