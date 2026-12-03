---
value: true
status: lean
lean: TopologyByExample.Helly.cardinalityContinuum
---
## Proof

The [single-jump functions](results/discrete-jumps.md) form a subset of cardinality $\mathfrak{c}$, giving $|H| \ge \mathfrak{c}$. For the reverse inequality, fix a countable dense subset $D \subseteq H$ by [separability](separable.md). By [first countability](first-countable.md), every point of $H$ is the limit of a sequence in $D$. Because $H$ is [Hausdorff](t2.md), each sequence in $D$ has at most one limit, so $|H| \le |D^{\mathbb{N}}| \le \aleph_0^{\aleph_0} = \mathfrak{c}$. Hence $|H| = \mathfrak{c}$. $\blacksquare$
