---
name: Second-countable linearly orderable spaces embed in the real line
kind: implication
hypotheses:
- second-countable
- linearly-orderable
conclusion: embeddable-in-real-line
status: lean
lean: TopologyByExample.PolishSpaces.secondCountable_linearlyOrderable_embeddableInRealLine
---
## Statement

Every [second-countable](../properties/second-countable.md), [linearly orderable](../properties/linearly-orderable.md) space is [embeddable in the real line](../properties/embeddable-in-real-line.md).

## Proof

Equip the space with a compatible linear order. Second countability ensures at most countably many order jumps and a countable order-dense skeleton; a strictly increasing map weighted over this countable skeleton and the jump gaps embeds the space homeomorphically into $\mathbb{R}$. $\blacksquare$
