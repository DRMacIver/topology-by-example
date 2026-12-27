---
name: 'Retracts given by block transpositions'
order: 16
status: lean
lean: TopologyByExample.PointwisePerm.Data.block_retractions
---
## Statement

Suppose $I=J\times K$ and $a\in K$. Give $K$ the discrete
topology. The power $K^J$ is a closed retract of
$\operatorname{Sym}(I)$. The $\Sigma$-product based at the constant
function $a$ is a closed retract of the countably supported group
$\operatorname{Count}(I)$.

## Proof

Associate to $f:J\to K$ the permutation exchanging $(j,a)$ and
$(j,f(j))$ in each block $\{j\}\times K$. When they coincide,
leave the block fixed. This depends continuously on $f$, since
each output coordinate depends on just one value of $f$.

Read a permutation $g$ by taking the second coordinate of $g(j,a)$
for each $j$. This continuous map is a left inverse of the block
construction. The image is closed, since it is the fixed point
set of the resulting retraction on a Hausdorff space.

If $f$ differs from the constant function $a$ at countably many
inputs then its permutation moves only countably many points.
Conversely a countably supported permutation can change only
countably many of the distinguished points $(j,a)$. Thus both
maps restrict as required. $\blacksquare$
