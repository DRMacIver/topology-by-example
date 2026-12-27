---
name: 'Uncountable homology passes up a retraction'
kind: general
concerns: {properties: [finitely-generated-homology]}
status: lean
lean: TopologyByExample.uncountable_singularHomology_of_retract
---
## Statement

Let $R$ be a commutative ring and let $i:X\to Y$ and $r:Y\to X$ be
continuous with $ri=1_X$. If $H_n(X;R)$ is uncountable then so is
$H_n(Y;R)$, for singular homology in any degree $n$.

## Proof

Functoriality gives $r_*i_*=1$, so $i_*$ is injective. $\blacksquare$
