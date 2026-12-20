---
name: Failure of additivity from a full sumset of integer sequences
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.LuzinSum.obstruction
references:
  - source: tsaban-2011-selection-survey
    locator: 'Problems 6.10 and 6.11, p. 9'
    note: 'Questions about consistent additivity of selection principles.'
---
## Statement

Suppose $A,B\subseteq\mathbb Z^{\mathbb N}$ satisfy
[finite selection for countable Borel $\omega$-covers](borel-omega-menger-images.md)
and $A+B=\mathbb Z^{\mathbb N}$. There are then two sets of reals
with the same selection property whose union fails
$S_{\mathrm{fin}}(\Gamma,\Omega)$.

## Proof

For each $n$ consider the open subsets of $A\cup B$ given by
$$
 U_{n,k}=\{x:x(n)<k\},\qquad k\in\mathbb N.
$$
They form a $\gamma$-cover. Every point lies in all sufficiently
late members, and the values at coordinate $n$ are unbounded above
since the sums exhaust $\mathbb Z^{\mathbb N}$. In particular the
members are proper and there are infinitely many distinct ones.

Given any finite choices, choose $b(n)$ so that every set chosen in
row $n$ is contained in $U_{n,b(n)}$. Take $x\in A$ and $y\in B$
with $x+y=2b$. If both belonged to $U_{n,b(n)}$, we would have
$x(n)+y(n)<2b(n)$. Thus no selected set contains the pair.

The finite-coordinate cylinders form a countable clopen base and
separate points, so $\mathbb Z^{\mathbb N}$
[embeds in the real line](zero-dimensional-second-countable-t1-implies-embeddable-in-real-line.md).
The embedding
preserves Borel sets and open sets relative to each subspace, so the
two images have the required properties. $\blacksquare$

Under the [continuum hypothesis](../axioms/ch.md) there is
[such a pair](ch-borel-omega-sumset.md), since
[single selection implies finite selection](selection-principles.md).
Each summand also satisfies
[$S_1(\Gamma,\Omega)$](borel-omega-to-gamma-omega.md), whereas their
union fails even finite selection from $\gamma$-covers. Consequently
none of the three selection properties is closed under finite unions
in this case.
