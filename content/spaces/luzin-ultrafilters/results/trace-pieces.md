---
name: Copies of βℕ carried by individual traces
order: 1
status: lean
lean: TopologyByExample.LuzinUltrafilters.trace_embedding
---
## Statement

For each $i<\omega_1$ there is an embedding of
[$\beta\mathbb N$](../../stone-cech-naturals/index.md) into
[$X$](../index.md) with image $\widehat{A_i}$.

## Proof

Enumerate $A_i$ without repetitions by $e\colon\mathbb N\to\mathbb N$.
Send an ultrafilter $p$ to
$$
e_*p=\{B\subseteq\mathbb N:e^{-1}(B)\in p\}.
$$
This ultrafilter contains $A_i$. The inverse image of
$\widehat B\cap X$ is $\widehat{e^{-1}(B)}$, so the map is continuous.
Since $e$ is injective, $e(S)\in e_*p$ exactly when $S\in p$.
This recovers $p$ and proves injectivity. Conversely, if $A_i\in q$,
then $\{S\subseteq\mathbb N:e(S)\in q\}$ is an ultrafilter mapped
to $q$. The continuous injection from the
[compact domain](../../stone-cech-naturals/compact.md) into the
[Hausdorff space $X$](../t2.md) is an embedding. $\blacksquare$
