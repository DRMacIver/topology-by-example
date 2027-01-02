---
name: 'When at most $\mathfrak b$ successful domains force cofinite capture on all rows'
kind: general
concerns:
  properties: [alpha-1, countable, frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.RowGraphs.forces_all
---
## Statement

Fix $\mathcal I\subseteq\mathcal P(\mathbb N)$ of size at most the
[bounding number](bounding-dominating-splitting-numbers.md). Consider
disjoint [converging arrays](alpha-triple-tails.md) with both later
[row ideals](alpha-triple-tests.md) full, at the unique nonisolated
point of a countable Hausdorff [almost discrete](../properties/almost-discrete.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space, and the
inference
$$
 \mathcal I\subseteq B\quad\Longrightarrow\quad B=\mathcal P(\mathbb N)
$$
for the cofinite row ideal $B$. This inference holds for all such arrays
if and only if $\mathcal I$ contains a
[hitting family](alpha-hitting-comparison.md) of size strictly below
$\mathfrak b$.

## Proof

The hitting condition says exactly that the
[hull of $\mathcal I$ is full](alpha-hitting-full.md). Every $B$
containing $\mathcal I$ contains its hull by
[closure](alpha-row-closure.md). If the hull is proper, apply
[simultaneous prescription](alpha-row-prescribe.md) with the one
negative request $\mathbb N$. $\blacksquare$

The same condition on $\mathcal I$ characterises the inference for all
converging arrays in all spaces, even with overlapping rows. Sufficiency
used only the closure theorem, which covers every such array.
$\blacksquare$
