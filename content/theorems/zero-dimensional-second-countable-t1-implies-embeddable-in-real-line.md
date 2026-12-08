---
name: Zero-dimensional second-countable T1 spaces embed in the real line
kind: implication
hypotheses:
- zero-dimensional
- second-countable
- t1
conclusion: embeddable-in-real-line
status: lean
lean: TopologyByExample.PolishSpaces.zeroDimensional_secondCountable_t1_embeddableInRealLine
---
## Statement

Every [zero-dimensional](../properties/zero-dimensional.md), [second-countable](../properties/second-countable.md) [$T_1$](../properties/t1.md) space is [embeddable in the real line](../properties/embeddable-in-real-line.md).

## Proof

Fix a countable clopen basis $(U_n)_{n \in \mathbb{N}}$. The characteristic map $x \mapsto \sum_{n=0}^{\infty} 2 \cdot 3^{-(n+1)} \mathbf{1}_{U_n}(x)$ embeds the space into the middle-thirds Cantor subset of $\mathbb{R}$. $\blacksquare$
