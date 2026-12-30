---
name: 'If $\mathsf{MA}(\aleph_1)$, R₁, pseudonormal or collectionwise Hausdorff nodec spaces of countable spread have countable networks and strong selection properties'
kind: general
concerns:
  properties: [nodec, countable-spread, r1, pseudonormal, collectionwise-hausdorff, markov-rothberger, sigma-compact, gamma-space, countable-network]
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.profile
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Let $X$ be [nodec](../properties/nodec.md) and of
[countable spread](../properties/countable-spread.md). If $X$ is
[$R_1$](../properties/r1.md),
[pseudonormal](../properties/pseudonormal.md) or
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md),
then $X$ has a [countable network](../properties/countable-network.md),
is [$\sigma$-compact](../properties/sigma-compact.md) and
[Markov Rothberger](../properties/markov-rothberger.md), and is a
[$\gamma$-space](../properties/gamma-space.md).

## Proof

The [indistinguishability classes](martin-nodec-countable-spread-quotient.md)
form a countable cover by compact sets and a countable network.
The Markov strategy covers one class per inning. For the
$\gamma$ property take members of an $\omega$-cover containing
increasing finite lists of classes exhausting the quotient. Each
chosen member misses a class, so it can occur only finitely often.
For finitely many classes there is no $\omega$-cover, and a Markov
strategy can repeat a finite list of classes. The empty case is
immediate. $\blacksquare$
