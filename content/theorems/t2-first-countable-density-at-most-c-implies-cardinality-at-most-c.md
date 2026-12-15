---
name: A space that is Hausdorff and is first countable and has density at most continuum has cardinality at most $\mathfrak{c}$
kind: implication
hypotheses:
- t2
- first-countable
- density-at-most-c
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.ForbiddenTriples.c13_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c13_1 _ _ inferInstance inferInstance h3 hn)
---
## Statement

If a space $X$ [is Hausdorff](../properties/t2.md), [is first countable](../properties/first-countable.md), and [has density at most continuum](../properties/density-at-most-c.md), then $X$ [has cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md).

## Proof

Choose a dense subset $D$ of size at most $\mathfrak{c}$. Since
[first countable spaces are Fréchet–Urysohn](first-countable-implies-frechet-urysohn.md),
for each $x\in\overline{D}=X$ we can choose a sequence in $D$ converging
to $x$. No sequence converges to two distinct points, since it would
have to be eventually in each of two disjoint neighbourhoods.
This gives an injection of $X$ into $D^{\mathbb{N}}$. Consequently
$|X|\le\mathfrak{c}^{\aleph_0}$, and
$\mathfrak{c}^{\aleph_0}=2^{\aleph_0\cdot\aleph_0}=\mathfrak{c}$. $\blacksquare$
