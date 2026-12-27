---
name: 'A section near infinity excludes the fixed-point property'
kind: general
concerns: {properties: [fixed-point-property]}
status: lean
lean: TopologyByExample.HasExteriorSection.not_fixedPointProperty
---
## Statement

Let $q:X\to\mathbb C$ be continuous. If $q$ has a continuous
section $s$ on $\{z:|z|>R\}$ for some real $R$, then $X$ fails the
fixed-point property.

## Proof

The continuous self-map $x\mapsto s(|q(x)|+|R|+1)$ strictly increases
$|q(x)|$. $\blacksquare$
