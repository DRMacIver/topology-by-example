---
name: Cofinite spaces are ω-Rothberger
kind: implication
hypotheses: [has-cofinite-topology]
conclusion: omega-rothberger
status: lean
lean: TopologyByExample.HasCofiniteTopology.omegaRothberger
---
## Statement

Every space with the [cofinite topology](../properties/has-cofinite-topology.md)
is [ω-Rothberger](../properties/omega-rothberger.md).

## Proof

Let $(\mathcal U_n)_{n\in\mathbb N}$ be a sequence of open $\omega$-covers.
The empty space admits no such cover. Fix a point $x$. At stage $n$ choose
$U_n\in\mathcal U_n$ containing
$$
\{x\}\cup\bigcup_{i<n}(X\setminus U_i).
$$
This is possible since each preceding choice contains $x$ and hence has
finite complement. The complements of the $U_n$ are pairwise disjoint.
Each point lies outside at most one $U_n$, so every finite subset is contained
in all but finitely many $U_n$. No $U_n$ is the whole space, as each came
from an $\omega$-cover. $\blacksquare$
