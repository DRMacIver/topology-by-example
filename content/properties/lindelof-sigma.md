---
name: Lindelöf Σ-space
aliases: [Lindelöf Sigma-space, countable network modulo a compact cover]
role: secondary
counted: false
lean: (TopologyByExample.LindelofSigma X)
lean_invariant: TopologyByExample.LindelofSigma.invariant
forms:
  adjective: a Lindelöf Σ-space
  predicate: is a Lindelöf Σ-space
  negation: is not a Lindelöf Σ-space
  plural: are Lindelöf Σ-spaces
  plural_negation: are not Lindelöf Σ-spaces
---
## Definition

A space $X$ is a **Lindelöf Σ-space** if it has a cover $\mathcal K$
by compact sets and a countable family $\mathcal N$ of subsets of $X$
such that whenever $K\in\mathcal K$ and $U$ is open with $K\subseteq U$,
some $N\in\mathcal N$ satisfies $K\subseteq N\subseteq U$.

## Motivation

Taking singletons for the compact sets gives the familiar condition of
[having a countable network](../theorems/countable-network-implies-lindelof-sigma.md).
Larger compact sets allow all [K-analytic spaces](../theorems/k-analytic-implies-lindelof-sigma.md).
The network controls [countable products](../theorems/lindelof-sigma-countable-products.md)
as well as [open covers](../theorems/lindelof-sigma-implies-lindelof.md).
In a regular space one can
[take the network members closed](../theorems/lindelof-sigma-closed-network.md).
