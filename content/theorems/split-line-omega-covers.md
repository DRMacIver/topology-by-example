---
name: 'Splitting points and deleting countable sets preserves ω-selection'
kind: general
concerns:
  properties: [omega-rothberger, omega-menger, totally-separated, countable-sets-closed]
status: lean
lean: TopologyByExample.SplitLuzin.selection
---
## Statement

Let $S\subseteq\mathbb R$. Form $T(S)$ by replacing each $s\in S$
by a lower copy $s^-$ and an upper copy $s^+$. A basic neighbourhood
of $s^-$ contains $s^-$ and both copies of all labels in
$(s-\varepsilon,s)\cap S$ except a countable set of labels.
At $s^+$ use $(s,s+\varepsilon)$ instead.

If $S$ in its ordinary topology is
[ω-Rothberger](../properties/omega-rothberger.md) or
[ω-Menger](../properties/omega-menger.md), so is $T(S)$.

## Proof

Refine the topology on $S$ by allowing countable deletions and write
$S'$ for the result. The two properties
[pass to $S'$](countable-deletions-omega-selections.md).

The projection $p:T(S)\to S'$ is continuous, closed and two-to-one.
For closedness take an open set containing both copies of $s$.
Combine a left neighbourhood of $s^-$ with a right neighbourhood
of $s^+$. Over some neighbourhood of $s$ in $S'$ the whole fibre
lies in the given open set. Thus the complement of the projection
of every closed set is open. Apply the
[finite-fibre theorem](closed-finite-fibres-omega-games.md). $\blacksquare$
