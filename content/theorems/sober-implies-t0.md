---
name: Sober spaces are T₀
kind: implication
hypotheses: [sober]
conclusion: t0
status: lean
lean: instance
---
## Statement

Every [sober](../properties/sober.md) space is [T₀](../properties/t0.md).

## Proof

By definition of sobriety, every nonempty irreducible closed subset has a unique generic point; applying this to point closures $\overline{\{x\}}$ gives T₀. $\blacksquare$
