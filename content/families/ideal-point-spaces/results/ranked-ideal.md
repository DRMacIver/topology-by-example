---
name: 'The topology on the ranked support ideal'
order: 15
status: lean
lean: TopologyByExample.IdealPoint.Ranked.lindelof_bits
---
## Statement

Let $D$ be the admitted labels of the [ranked ideal](../../../spaces/ranked-ideal/index.md)
and let $\mathcal I$ consist of all subsets of admitted supports.
The characteristic functions of the members of $\mathcal I$ form
a Lindelöf subspace of $\{0,1\}^D$.

## Proof

Each subset of an admitted support is itself
[an admitted support](../../ranked-support-products/results/ideal.md).
All its labels are admitted. Thus restricting the characteristic
functions from the set of all labels to $D$ is a bijection with
inverse extension by zero. Both maps are continuous coordinate by
coordinate, and the [space before restriction](../../ranked-support-products/values/lindelof.md)
is Lindelöf. $\blacksquare$
