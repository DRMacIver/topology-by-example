---
name: 'Selection principles in nodec spaces of countable spread under Martin''s axiom'
kind: general
concerns:
  properties: [nodec, countable-spread, r1, pseudonormal, collectionwise-hausdorff, markov-rothberger, sigma-compact, gamma-space, countable-network]
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.profile
---
## Statement

Assume $\mathsf{MA}(\aleph_1)$. Let $X$ be nodec and of countable
spread. If $X$ is $R_1$, pseudonormal or collectionwise Hausdorff,
then $X$ has a countable network, is $\sigma$-compact and Markov
Rothberger, and is a $\gamma$-space.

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
