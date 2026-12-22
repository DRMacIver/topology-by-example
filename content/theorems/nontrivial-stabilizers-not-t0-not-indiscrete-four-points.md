---
name: Four points from nontrivial stabilizers and indistinguishable points
kind: implication
hypotheses: [~t0, ~indiscrete, nontrivial-point-stabilizers]
conclusion: at-least-four-points
status: lean
lean: TopologyByExample.PointStabilizers.four_of_not_t0_not_indiscrete
---
## Statement

A space that is neither [T₀](../properties/t0.md) nor
[indiscrete](../properties/indiscrete.md) and has
[nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md)
has [at least four points](../properties/at-least-four-points.md).

## Proof

Choose distinct topologically indistinguishable points $a,b$. Since the
space is not indiscrete, some point $c$ is distinguishable from $a$.
Take a nonidentity homeomorphism $f$ fixing $a$.

If $f(b)\ne b$, then $f(b)$ is indistinguishable from $a$ and distinct
from $a$ and $b$, giving a fourth point besides $a,b,c$. Otherwise
$f$ fixes both $a$ and $b$. Any point moved by $f$ and its image then
give two further distinct points. $\blacksquare$
