---
name: 'Star-compact spaces are pseudocompact'
kind: implication
hypotheses: [star-compact]
conclusion: pseudocompact
status: lean
lean: TopologyByExample.StarCover.StarCompact.pseudocompact
---
## Statement

Every [star-compact](../properties/star-compact.md) space is
[pseudocompact](../properties/pseudocompact.md).

## Proof

For a continuous $f:X\to\mathbb R$, the range $f[X]$ is
[star-compact](family-star-continuous-images.md) and T₁, hence
[feebly compact](t1-star-compact-implies-feebly-compact.md) and
[pseudocompact](feebly-compact-implies-pseudocompact.md).
Its continuous inclusion into the real line is therefore bounded. $\blacksquare$
