---
name: Second-countable homogeneous totally separated spaces with a torsion homeomorphism group are countable
kind: implication
hypotheses: [second-countable, homogeneous, totally-separated, torsion-homeomorphism-group]
conclusion: countable
status: lean
lean: TopologyByExample.HomeoGroups.LongCycles.countable_of_torsion
---
## Statement

Every [second-countable](../properties/second-countable.md) [homogeneous](../properties/homogeneous.md)
[totally separated](../properties/totally-separated.md) space with a
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md) is
[countable](../properties/countable.md).

## Proof

Suppose the space $X$ is uncountable, fix a countable base and a point $x$, and for each $y$
choose a homeomorphism $h_y$ with $h_y(x) = y$. For each basic neighbourhood $B$ of $y$ record
basic open sets $D$ and $E$ with $y \in D \subseteq h_y(E) \subseteq B$. Since there are only
countably many possible records and $X$ is uncountable, there is a point $p$ every
neighbourhood of which contains infinitely many points sharing any given finite part of the
record of $p$.

Total separation gives a decreasing sequence of clopen neighbourhoods of $p$ with intersection
$\{p\}$, chosen so that each successive difference contains many points whose records match
that of $p$ to the relevant depth. Inside each difference, cyclically permute disjoint clopen
copies of a neighbourhood of $x$ by the maps $h_z \circ h_y^{-1}$; the matching records make
the combined map and its inverse continuous at $p$. Using longer and longer cycles in later
differences produces a homeomorphism of infinite order, a contradiction. $\blacksquare$
