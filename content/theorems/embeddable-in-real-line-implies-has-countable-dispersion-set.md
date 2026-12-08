---
name: Spaces embeddable in the real line have a countable dispersion set
kind: implication
hypotheses:
- embeddable-in-real-line
conclusion: has-countable-dispersion-set
status: lean
lean: TopologyByExample.PolishSpaces.embeddableInRealLine_hasCountableDispersionSet
---
## Statement

Every space [embeddable in the real line](../properties/embeddable-in-real-line.md) [has a countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

For an embedding $f : X \to \mathbb{R}$, the set $D = f^{-1}(\mathbb{Q})$ is countable, and $X \setminus D$ embeds into the irrationals $\mathbb{R} \setminus \mathbb{Q}$, which is totally disconnected. $\blacksquare$
