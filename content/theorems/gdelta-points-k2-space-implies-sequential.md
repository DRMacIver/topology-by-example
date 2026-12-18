---
name: Compactly generated spaces with countable pseudocharacter are sequential
kind: implication
hypotheses: [gdelta-points, k2-space]
conclusion: sequential
status: lean
lean: TopologyByExample.sequential_of_compactlyGenerated_gdeltaPoints
---
## Statement

Every [compactly generated](../properties/k2-space.md) space with
[$G_\delta$ points](../properties/gdelta-points.md) is
[sequential](../properties/sequential.md).

## Proof

Let $A$ be sequentially closed in $X$. By compact generation it suffices
to show that $f^{-1}(A)$ is closed for every continuous map $f:K\to X$
from a compact Hausdorff space.

Fix $t$ in the closure of $f^{-1}(A)$. Write $\{f(t)\}=\bigcap_n U_n$
with each $U_n$ open. By regularity of $K$, choose a closed neighbourhood
$C_n$ of $t$ contained in $f^{-1}(U_n)$. For each $n$ pick
$b_n\in f^{-1}(A)\cap C_0\cap\cdots\cap C_n$.

We claim that $f(b_n)\to f(t)$. For any open neighbourhood $V$ of $f(t)$,
the compact set $K\setminus f^{-1}(V)$ is covered by the open sets
$K\setminus C_i$, since $\bigcap_i C_i\subseteq f^{-1}(\{f(t)\})$.
Take a finite subcover. Eventually $b_n$ belongs to every $C_i$ indexed
by this finite list, so $f(b_n)\in V$. Sequential closedness gives
$f(t)\in A$, as required. $\blacksquare$
