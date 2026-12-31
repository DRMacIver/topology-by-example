---
name: 'An $\omega$-bounded space of countable tightness is a $k_1$-space'
kind: implication
hypotheses: [countable-tightness, omega-bounded]
conclusion: k1-space
status: lean
lean: TopologyByExample.compactlyCoherent_of_omegaBounded_countablyTight
lean_proof: "@TopologyByExample.compactlyCoherent_of_omegaBounded_countablyTight X t h1 h2"
---
## Statement

Every [$\omega$-bounded](../properties/omega-bounded.md) space of
[countable tightness](../properties/countable-tightness.md) is a
[$k_1$-space](../properties/k1-space.md).

## Proof

Suppose $A$ meets every compact subspace in a relatively closed
set. Given $x\in\overline A$, choose a countable $B\subseteq A$
with $x\in\overline B$. By $\omega$-boundedness, $K=\overline B$
is compact. Thus $A\cap K$ is closed in $K$ and contains the dense
subset $B$ of $K$. Hence $K\subseteq A$ and in particular $x\in A$.
So $A$ is closed. $\blacksquare$
