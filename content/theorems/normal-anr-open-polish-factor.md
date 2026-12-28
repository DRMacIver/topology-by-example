---
name: Open Polish quotients of absolute neighbourhood retracts for normal spaces
kind: general
concerns: {properties: [normal, t1, t2, gdelta-diagonal, polish]}
status: lean
lean: TopologyByExample.IsNormalANR.open_polish_factor_of_diagonal
---
## Statement

Let $Y$ be an [absolute neighbourhood retract for normal spaces](normal-anr-extensor.md)
and $Z$ a [Hausdorff](../properties/t2.md) space with a
[Gδ diagonal](../properties/gdelta-diagonal.md).
Every continuous map $g:Y\to Z$ factors as $q\circ p$, where
$p:Y\to T$ is a continuous open surjection onto a
[Polish](../properties/polish.md) space and $q:T\to Z$ is continuous.

## Proof

Use the evaluation embedding $e$ of $Y$ in $[0,1]^{C(Y,[0,1])}$.
As in the [countable chain condition argument](normal-anr-countable-chain.md),
the images of disjoint closed sets have disjoint open neighbourhoods.
There is therefore a [left inverse](normal-anr-left-inverse.md) $f$
continuous at the points of $e(Y)$.

The function $g\circ f$ is continuous at each such point. Choose
[countably many coordinates](cube-continuity-countable-coordinates.md)
determining its values at points of continuity. Enlarge the coordinate
set to $M$ giving an [open projection with Polish image](cube-open-polish-projection.md).
Then $p=\pi_M\circ e$ maps $Y$ continuously and openly onto its image
$T$. If $p(y)=p(y')$, then $g(f(e(y)))=g(f(e(y')))$, so $g(y)=g(y')$.
The resulting function $q:T\to Z$ with $q\circ p=g$ is continuous
since $p$ is a quotient map. $\blacksquare$
