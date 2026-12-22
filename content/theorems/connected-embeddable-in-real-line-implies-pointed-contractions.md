---
name: 'Connected subspaces of the real line have pointed contractions'
kind: implication
hypotheses: [connected, embeddable-in-real-line]
conclusion: pointed-contractions
status: lean
lean: TopologyByExample.RealInterval.pointedContraction
---
## Statement

A [connected](../properties/connected.md) space that is [embeddable in the real line](../properties/embeddable-in-real-line.md) has [pointed contractions at every point](../properties/pointed-contractions.md).

## Proof

A connected subset of $\mathbb R$ contains every real number between two of its points. So we may assume that the
space is a convex set $J \subseteq \mathbb R$. If $J$ is empty, there is nothing to prove. Let $p \in J$ and put
$H(t, x) = (1 - t)x + tp$ for $t \in [0, 1]$ and $x \in J$. This number lies between $x$ and $p$, so it belongs to
$J$, and $H$ is continuous. Moreover, $H(0, x) = x$, $H(1, x) = p$ and $H(t, p) = p$ for all $x \in J$ and
$t \in [0, 1]$. $\blacksquare$
