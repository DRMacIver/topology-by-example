---
name: 'Every T₁ Lindelöf Σ-space is a D-space'
kind: implication
hypotheses: [t1, lindelof-sigma]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.SparseCube.Greedy.of_sigma
references:
  - source: buzyakova-2002-strong-sigma
    locator: 'Theorem, pp. 494–495'
    note: 'The paper treats strong Σ-spaces under a Tychonoff convention. The countable network argument here only requires the T₁ axiom.'
---
## Statement

Every [$T_1$](../properties/t1.md)
[Lindelöf $\Sigma$-space](../properties/lindelof-sigma.md)
has [van Douwen's D property](../properties/van-douwen-d-space.md).

## Proof

Let $U_x$ be an open neighbourhood of each point $x$. Choose a
compact cover and a countable family $\mathcal N$ such that every
open neighbourhood of a member $K$ of the cover contains an
$N\in\mathcal N$ with $K\subseteq N$. List the members of
$\mathcal N$ with each occurring infinitely often, adjoining the
empty set if necessary.

At each step try to cover the next $N$ by the neighbourhoods of
the centres chosen so far together with those of finitely many
new centres outside the region already covered. Make such a choice
whenever possible.

Let $W$ be the union of all the chosen neighbourhoods. For a
compact $K$ of the cover, the chosen neighbourhoods together with
all $U_x$ for $x\notin W$ cover $K$. Select finitely many of these
and take $N\in\mathcal N$ between $K$ and their union. Consider a
visit to $N$ after all the selected centres in $W$ have been
chosen. Those outside $W$ are still available. Hence at this visit
it is possible to cover $N$, so $K\subseteq W$.

Thus $W$ is the entire space. Every point has an open neighbourhood
meeting only finitely many chosen centres, since later centres
avoid the region already covered. The $T_1$ condition now makes
the set of chosen centres closed and discrete. $\blacksquare$
