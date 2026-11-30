---
name: Sequences that go off to infinity converge to every point
status: lean
lean: TopologyByExample.CompactComplement.tendsto_atTop_nhds_of_tendsto_cocompact
order: 2
---
## Statement

Let $(x_n)$ be a sequence of real numbers such that for every set $K$ that is
compact in the Euclidean topology, $x_n \notin K$ for all sufficiently large $n$.
Then $(x_n)$ converges to every point of $\mathbb{R}$ in the compact complement
topology.

## Proof

Let $x \in \mathbb{R}$ and let $U$ be an open set containing $x$. Then $U$ is
nonempty, so $K = \mathbb{R} \setminus U$ is compact in the Euclidean topology. By
hypothesis $x_n \notin K$, that is, $x_n \in U$, for all sufficiently large $n$.
$\blacksquare$

The hypothesis says that $|x_n| \to \infty$, since a set is compact in the Euclidean
topology exactly when it is closed and bounded.
