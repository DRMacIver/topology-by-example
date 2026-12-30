---
name: 'Hereditary Hurewicz selection with thick neighbourhoods'
kind: general
concerns:
  properties: [hurewicz, omega-hurewicz, hereditarily-lindelof]
  operators: [product]
status: lean
lean: TopologyByExample.DensityPowers.selection
---
## Statement

Let $e:X\to\mathbb R$ be an injection satisfying the
[neighbourhood condition](thick-neighbourhoods-lift.md).
For every $m\ge 1$ and every Lebesgue null $N\subseteq\mathbb R^m$,
assume that some countable $C\subseteq\mathbb R$ makes all tuples
of distinct points of $e(X)\setminus C$ avoid $N$.

In each finite power of $X$, given a sequence of open families, one
can choose finitely many sets in each family so that each point in
all the family unions is covered by the choices in all but finitely
many families. In particular every subspace of every finite power is
[Hurewicz](../properties/hurewicz.md).

## Proof

First suppose $e(X)$ is bounded. Lift the families to the power
of the measure refinement of a bounded open interval containing
$e(X)$ by the [lifting lemma](thick-neighbourhoods-lift.md).
Choose [finite selections up to a null set](measure-traces-finite-selections.md)
there and pull them back. Every exceptional tuple either repeats a
coordinate or has some coordinate in the countable set $e^{-1}(C)$
supplied by the hypothesis for that null set. Apply
[induction on tuple length](hurewicz-exceptional-tuples.md)
to remove these exceptions.

In general put $X_j=e^{-1}((-j,j))$. The hypotheses pass to the
restrictions $e|_{X_j}$. In family $k$, combine the selections
for $X_j^m$ with $j\leq k$, choosing the corresponding original
open sets. Each tuple belongs to some $X_j^m$, so these choices
eventually cover every tuple in all the family unions.

For any subspace, extend each member of each of its open covers to
an open set in the power. Every point of the subspace lies in all
the resulting family unions, as required. $\blacksquare$
