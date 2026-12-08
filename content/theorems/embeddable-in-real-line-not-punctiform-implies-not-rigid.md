---
name: Non-punctiform spaces embeddable in the real line are not rigid
kind: implication
hypotheses:
- embeddable-in-real-line
- ~punctiform
conclusion: ~rigid
status: lean
lean: TopologyByExample.PolishSpaces.embeddableInRealLine_not_punctiform_not_rigid
---
## Statement

No space that is [embeddable in the real line](../properties/embeddable-in-real-line.md) and not [punctiform](../properties/punctiform.md) is [rigid](../properties/rigid.md).

## Proof

If $X$ embeds into $\mathbb{R}$ via $f$ and is not punctiform, then $\mathbb{R} \setminus f(X)$ is not dense in $\mathbb{R}$, so $f(X)$ contains a nondegenerate closed interval $[a, b]$. A piecewise-linear homeomorphism of $\mathbb{R}$ that shifts the midpoint $(a+b)/2$ inside $(a, b)$ and is the identity outside $(a, b)$ preserves $f(X)$ and induces a nontrivial autohomeomorphism of $X$. $\blacksquare$
