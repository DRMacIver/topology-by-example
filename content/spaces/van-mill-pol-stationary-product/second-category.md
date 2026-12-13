---
value: false
status: lean
lean: TopologyByExample.CoreProductTransfers.vanMillPolStationaryProduct_not_secondCategory
---
For each $n \in \mathbb{N}$, let $D_n = \{(x, y) \in X(B) \times X(\omega_1 \setminus B) : (\exists i,\, y_n < x_i) \text{ and } (\exists j,\, x_n < y_j)\}$. Each $D_n$ is open and dense because both $B$ and $\omega_1 \setminus B$ are unbounded in $\omega_1$, so its complement is closed and nowhere dense. Any $(x, y) \in \bigcap_{n \in \mathbb{N}} D_n$ would satisfy $\sup_n x_n = \sup_n y_n \in B \cap (\omega_1 \setminus B) = \emptyset$, so $\bigcap_{n \in \mathbb{N}} D_n = \emptyset$. Hence $X(B) \times X(\omega_1 \setminus B) = \bigcup_{n \in \mathbb{N}} D_n^c$ is meagre, and therefore not of [second category](../../properties/second-category.md). $\blacksquare$
