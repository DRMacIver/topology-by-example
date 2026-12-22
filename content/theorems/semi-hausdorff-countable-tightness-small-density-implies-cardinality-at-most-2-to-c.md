---
name: A cardinal bound from countable tightness and semi-Hausdorff separation
kind: implication
hypotheses: [semi-hausdorff, countable-tightness, density-at-most-c]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.DenseClosureCodes.semi
---
## Statement

A [semi-Hausdorff](../properties/semi-hausdorff.md) space of
[countable tightness](../properties/countable-tightness.md) and
[density at most the continuum](../properties/density-at-most-c.md)
has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

Fix a dense set $D$ of size at most $\mathfrak c$. For each $x$ record
the sequences in $D$ whose ranges have $x$ in their closure. There are
at most $\mathfrak c^{\aleph_0}=\mathfrak c$ sequences, hence at most
$2^{\mathfrak c}$ possible records.

These records determine membership in every regular open set $U$.
Indeed, suppose $x\in U$ and $y\notin U$. The exterior
$V=X\setminus\overline U$ satisfies
$$\overline V=X\setminus\operatorname{int}\overline U=X\setminus U.$$
Thus $y\in\overline V$ even when $y$ lies on the boundary of $U$.
Since $V$ is open, $V\cap D$ is dense in $V$. By countable tightness
$y$ belongs to the closure of a countable subset of $V\cap D$.
Enumerating this subset, allowing repetitions, gives a sequence recorded
at $y$ and absent at $x$, since it misses the open neighbourhood $U$ of $x$.

Semi-Hausdorff separation supplies such a $U$ for any two distinct points.
Therefore the records distinguish all points. $\blacksquare$
