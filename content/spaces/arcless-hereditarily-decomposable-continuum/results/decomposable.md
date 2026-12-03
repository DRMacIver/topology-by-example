---
name: A cover by two proper subcontinua
status: lean
lean: TopologyByExample.SineInsertionConstruction.exists_decomposition
---
## Statement

There are proper compact connected subsets $A, B \subsetneq M$ such that $M = A \cup B$.

## Proof

The space $M$ is a nondegenerate continuum (being [compact](../compact.md), [connected](../connected.md), [metrizable](../metrizable.md), and projecting onto $X_0 = I$) and is [hereditarily decomposable](hereditarily-decomposable.md). Applying hereditary decomposability to $M$ itself yields proper subcontinua $A, B \subsetneq M$ with $M = A \cup B$. $\blacksquare$
