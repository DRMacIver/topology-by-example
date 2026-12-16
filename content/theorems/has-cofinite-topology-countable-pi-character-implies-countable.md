---
name: 'Local π-bases in cofinite spaces'
kind: implication
hypotheses: [has-cofinite-topology, countable-pi-character]
conclusion: countable
status: lean
lean: TopologyByExample.HasCofiniteTopology.countable_of_pi
cross_ids:
  pi-base: [T000910]
---
## Statement

Every cofinite space of countable $\pi$-character is countable.

## Proof

Suppose the space is nonempty and take a countable local $\pi$-base
at $x$. For every $y\ne x$ some member lies in the open complement
of $y$. Thus the finite complements of the base members together cover
all points other than $x$.
$\blacksquare$
