---
name: 'A nowhere dense Cantor copy'
order: 17
status: lean
lean: TopologyByExample.ThinDeletion.cantor_test
when: [polish, uncountable]
---
## Statement

Every uncountable Polish space $X$ contains a closed nowhere
dense copy of Cantor space.

## Proof

By the perfect set theorem embed Cantor space $C$ in $X$.
Interleaving digits identifies $C^2$ with $C$. The image of
a fibre $\{p\}\times C$ is compact and hence closed in $X$.
It has empty interior even relative to the square, since
$C$ has no isolated points. It therefore has empty interior
in $X$. $\blacksquare$
