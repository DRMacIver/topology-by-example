---
name: Inverse limit
aliases: [projective limit, inverse system, bonding map]
topics: [basics, compactness, connectedness]
summary: The subspace of a product consisting of coherent threads compatible with a directed system of continuous bonding maps.
---
## Definition

An **inverse system** of topological spaces consists of a [directed](dcpo.md) preordered index set $(I, \le)$, a family of topological spaces $\{X_i\}_{i \in I}$, and continuous **bonding maps** $f_{ij} : X_j \to X_i$ for all $i \le j$ such that $f_{ii} = \mathrm{id}_{X_i}$ and $f_{ij} \circ f_{jk} = f_{ik}$ whenever $i \le j \le k$.

The **inverse limit** (or **projective limit**) of the system is the subspace
$$\varprojlim X_i = \Bigl\{ (x_i)_{i \in I} \in \prod_{i \in I} X_i : f_{ij}(x_j) = x_i \text{ for all } i \le j \Bigr\}$$
of the [product](../operators/product.md) $\prod_{i \in I} X_i$.

## Basic properties and examples

If every $X_i$ is [Hausdorff](../properties/t2.md), then $\varprojlim X_i$ is a closed subset of $\prod_{i \in I} X_i$. Consequently, the inverse limit of a system of nonempty [compact](../properties/compact.md) Hausdorff spaces is nonempty, compact, and Hausdorff; if in addition every $X_i$ is [connected](../properties/connected.md), then the inverse limit is a [continuum](continuum-theory.md).

Inverse limits of simple spaces over $\mathbb{N}$ (inverse sequences) or transfinite ordinals produce many rich continua and compacta, including the [dyadic solenoid](../spaces/dyadic-solenoid/index.md), the [bucket-handle continuum](../spaces/bucket-handle/index.md), and the [pseudo-arc](../spaces/pseudo-arc/index.md).
