---
name: 'Exact $\pi$-weight'
status: lean
lean: TopologyByExample.SplitPower.SplitSet.pi_weight
order: 22
---
## Statement

The [$\pi$-weight](../../../properties/countable-pi-weight.md)
of $X^I$ is $\kappa=\max(\aleph_0,|I|)$.

## Proof

A $\pi$-base is a local $\pi$-base at each point, giving the
[lower bound](character.md). For $|I|\leq\mathfrak c$ take a
[countable dense set](separability.md) and at each of its points
a neighbourhood base of size at most $\kappa$. Their union
refines every nonempty open set. For $|I|>\mathfrak c$ the
[weight](weight.md) is already $\kappa$, since $|Y|\leq\mathfrak c$. $\blacksquare$
