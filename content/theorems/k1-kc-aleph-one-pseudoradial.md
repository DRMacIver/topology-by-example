---
name: 'Compactly coherent KC spaces of size $\aleph_1$ are pseudoradial'
kind: implication
hypotheses: [cardinality-aleph-one, k1-space, kc-space]
conclusion: pseudoradial
status: lean
lean: TopologyByExample.CompactRemainders.pseudo_of_kc
---
## Statement

Every [compactly coherent](../properties/k1-space.md) [KC space](../properties/kc-space.md)
of [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md) is
[pseudoradial](../properties/pseudoradial.md).

## Proof

Let $A$ be radially closed in such a space $X$. Fix a compact subset $K$ of $X$.
It suffices to prove that $H=K\cap A$ is compact. Indeed, $H$ will then be
closed by the KC property, so compact coherence will give closedness of $A$.

Since $K$ is closed, $H$ is radially closed. Every sequence in $H$ has a
subsequence converging in $K$ by
[sequential compactness at this cardinality](sequential-compact-subsets-aleph-one.md).
Its limit belongs to $H$, so $H$ is sequentially compact and
[hence countably compact](sequentially-compact-implies-countably-compact.md).

Suppose some cover of $H$ by open sets in $X$ has no finite subcover.
Enumerate $X$ as $(x_\alpha)_{\alpha<\omega_1}$. By choosing a cover member
for each point of $H$ and allowing repetitions, take the cover to be
$(U_\alpha)_{\alpha<\omega_1}$. Call an open set $W$ *admissible* if no
finite family of the $U_\alpha$ covers $H\setminus W$.

*Enlarging an admissible set.* Given $x\in X$, some open neighbourhood $V$
of $x$ makes $W\cup V$ admissible. Otherwise, choose for each $\alpha$
a point $y_\alpha$ of $H\setminus W$ outside every $U_\beta$ with
$\beta\leq\alpha$. This is possible since $H\setminus W$ is countably
compact and the initial segment is countable. For each open neighbourhood
$V$ of $x$, finitely many cover members cover $H\setminus(W\cup V)$.
Once $\alpha$ exceeds their indices, $y_\alpha\in V$. Hence
$y_\alpha\to x$, so $x\in H$ by radial closedness. But a cover member
containing $x$ is a neighbourhood that the sequence eventually avoids.

*Covering the compact set.* Starting with the empty set, form increasing
admissible open sets $W_\alpha$ by enlarging the union of the earlier sets
to contain $x_\alpha$. That union is admissible. Otherwise the countably
many earlier sets together with finitely many cover members cover $H$.
Countable compactness gives a finite subcover, contradicting admissibility
of the largest earlier set used, or of the empty set if none was used.
The $W_\alpha$ cover $K$, so by compactness a single one contains $K$.
This contradicts admissibility. $\blacksquare$
