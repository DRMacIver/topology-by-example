---
name: Spaces defined by ultrafilter limits of rows
kind: general
concerns: {properties: [sequentially-discrete, t2, submetrizable]}
status: lean
lean: TopologyByExample.UltrafilterRows.no_sequences
---
## Statement

Fix a free ultrafilter $p$ on $\mathbb N$. At each point $x$ of a set
$X$ take an array $a_x:\mathbb N^2\to X$. Declare $U$ open if
$$
x\in U\quad\Longrightarrow\quad
\{n:a_x(i,n)\in U\}\in p\quad\text{for every }i.
$$
Suppose $e:X\to Y$ is an injection into a Hausdorff space and, for
each $x$, all but finitely many entries of $e\circ a_x$ belong to
each neighbourhood of $e(x)$. Then $e$ is continuous and $X$ is
Hausdorff and [sequentially discrete](../properties/sequentially-discrete.md).

## Proof

The preimage of an open neighbourhood of $e(x)$ contains cofinitely
many entries of each row at $x$, proving continuity. Injectivity gives
the Hausdorff property. The defining ultrafilters at $x$ are the
images of $p$ under the row maps. Apply
[sequential discreteness for ultrafilter topologies](ultrafilter-generated-sequential-discreteness.md). $\blacksquare$
