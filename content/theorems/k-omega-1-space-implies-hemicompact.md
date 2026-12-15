---
name: Compact testing sequences yield hemicompactness
kind: implication
hypotheses: [k-omega-1-space]
conclusion: hemicompact
status: lean
lean: TopologyByExample.CompactTests.hemicompact_of_kOmega
lean_proof: "@TopologyByExample.CompactTests.hemicompact_of_kOmega X _ h1"
---
## Statement

Every [$k_{\omega,1}$-space](../properties/k-omega-1-space.md)
is [hemicompact](../properties/hemicompact.md).

## Proof

Let $K_n$ be an increasing compact cover that tests closedness. The
saturation $S_n$ of $K_n$ is compact, since any open set containing $K_n$
contains $S_n$. Suppose some compact set $A$ is contained in none of the
$S_n$. Choose $x_n\in A\setminus S_n$. Then $\overline{\{x_n\}}$ misses
$K_n$, since some open set containing $K_n$ omits $x_n$.

For each $n$ put $C_n=\bigcup_{i\ge n}\overline{\{x_i\}}$.
On $K_m$ only the terms with $i<m$ can contribute, so every trace is
closed. Thus each $C_n$ is closed. The complements are increasing and
cover the space, since $K_n$ misses $C_n$. None contains $A$, contradicting
compactness. $\blacksquare$
