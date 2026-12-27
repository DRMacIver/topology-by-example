---
name: 'Bernstein fibres'
order: 1
status: lean
lean: TopologyByExample.VerticalBernstein.fibre_bernstein
---
## Statement

For every $a\in\mathbb C$,
$F_a=\{v\in\mathbb C^2:(a,v)\in X\}$ is a Bernstein set.
In particular it is dense and Baire.

## Proof

The map $v\mapsto(a,v)$ is a continuous injection of a Polish space.
Apply the [preimage result](../../bernstein-colors/results/preimage.md),
then [density](../../bernstein-colors/results/density.md) and
[Baireness](../../bernstein-colors/values/baire.md) for Bernstein sets. $\blacksquare$
