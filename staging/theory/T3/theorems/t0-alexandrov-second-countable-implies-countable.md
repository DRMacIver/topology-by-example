---
name: Second countable Alexandrov T₀ spaces are countable
kind: implication
hypotheses: [t0, alexandrov, second-countable]
conclusion: countable
status: lean
lean: TopologyByExample.countable_of_alexandrovDiscrete_of_secondCountableTopology
cross_ids:
  pi-base: [T000557]
---
## Statement

Every [T₀](../properties/t0.md) [Alexandrov](../properties/alexandrov.md)
[second countable](../properties/second-countable.md) space is
[countable](../properties/countable.md).

## Proof

Let $X$ be such a space and $\mathcal{B}$ a countable base. For $x \in X$ let
$U_x$ be the intersection of all open sets containing $x$; it is open, since $X$ is
Alexandrov, and it is the smallest open set containing $x$.

Some $B \in \mathcal{B}$ satisfies $x \in B \subseteq U_x$. Since $B$ is open and
contains $x$, also $U_x \subseteq B$, so $U_x = B \in \mathcal{B}$. Thus
$x \mapsto U_x$ maps $X$ into $\mathcal{B}$.

This map is injective. If $U_x = U_y$, then an open set contains $x$ if and only if
it contains $U_x$, if and only if it contains $U_y$, if and only if it contains $y$.
Since $X$ is T₀, $x = y$.

So $X$ injects into the countable set $\mathcal{B}$ and is countable.
$\blacksquare$
