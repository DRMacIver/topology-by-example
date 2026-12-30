---
name: 'In a separable Hausdorff space, sets of fewer than $\mathfrak b$ nonisolated points are meagre'
kind: general
concerns:
  properties: [separable, t2]
status: lean
lean: TopologyByExample.NodecDensity.meagre
---
## Statement

Let $X$ be [separable](../properties/separable.md) and
[Hausdorff](../properties/t2.md). If $A\subseteq X$ contains no
isolated point of $X$ and $|A|<\mathfrak b$, then $A$ is
[meagre](../glossary/meagre-and-nowhere-dense.md) in $X$. Here
$\mathfrak b$ is the
[bounding number](../axioms/bounding-number-aleph-one.md), the least
size of a family in $\mathbb N^{\mathbb N}$ with no common eventual
upper bound.

## Proof

Assume $X$ is nonempty. Take a dense sequence $(p_i)$. For each
$i,j$ choose an open neighbourhood $U_{ij}$ of $p_i$ whose closure
misses $p_j$ when $p_j\ne p_i$. This uses just Hausdorff separation.

Each $N_i=(\bigcap_j U_{ij})\setminus\{p_i\}$ is nowhere dense.
Indeed, an open set meeting $N_i$ contains a nonempty open part
missing $p_i$, hence contains some $p_j\ne p_i$. This point lies
outside $\overline{U_{ij}}$ and therefore outside $\overline{N_i}$.

Discard from $A$ the sets $N_i$ and the sequence points. What we
discard is meagre, since each sequence point in $A$ is nonisolated.
For every remaining $x$ and each $i$ choose a $j_i(x)$ with
$x\notin U_{i,j_i(x)}$. There is a single $g$ eventually bounding
all the functions $n\mapsto\max_{i\le n} j_i(x)$. Put

$$W_n=\bigcup_{i\le n}\bigcap_{j\le g(n)}U_{ij}.$$

Every tail union $\bigcup_{n\ge k}W_n$ is dense open, since it
contains all the $p_i$. Each remaining $x$ misses some tail union.
The complements of the tail unions thus witness meagreness. $\blacksquare$
