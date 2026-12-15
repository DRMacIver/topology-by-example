---
name: Contractible linearly orderable spaces are second countable
kind: implication
hypotheses: [contractible, linearly-orderable]
conclusion: second-countable
status: lean
lean: TopologyByExample.secondCountableTopology_of_contractibleSpace_orderTopology
lean_proof: "by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.secondCountableTopology_of_contractibleSpace_orderTopology"
---
## Statement

Every [contractible](../properties/contractible.md) [linearly orderable](../properties/linearly-orderable.md) space is [second countable](../properties/second-countable.md).

## Proof

Let $X$ be contractible with the order topology of a linear order. By the proof that [contractible linearly orderable spaces are σ-compact](contractible-linearly-orderable-implies-sigma-compact.md), $X$ is connected and there are sequences $(a_m)$ and $(b_n)$ with $X = \bigcup_{m,n} [a_m, b_n]$. The space is [path connected](contractible-implies-path-connected.md), so for each pair $(m, n)$ with $a_m \le b_n$ there is a path $\gamma_{mn}$ from $a_m$ to $b_n$. Its image is connected, and a connected subset of a linearly ordered space contains every point between two of its points, so the image contains $[a_m, b_n]$. Hence $X$ is the union of the countably many sets $\gamma_{mn}([0, 1])$, and the images of the rational points of $[0, 1]$ form a countable dense subset. Thus $X$ is separable, and [connected separable linearly orderable spaces are second countable](linearly-orderable-connected-separable-implies-second-countable.md). $\blacksquare$
