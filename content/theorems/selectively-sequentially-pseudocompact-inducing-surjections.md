---
name: 'Selective sequential pseudocompactness under inducing surjections'
kind: general
concerns:
  properties: [selectively-sequentially-pseudocompact]
status: lean
lean: TopologyByExample.SelectivelySequentiallyPseudocompactSpace.induced_iff
---
## Statement

Let $f:X\to Y$ be a surjection and suppose the open sets in $X$ are
precisely the preimages of open sets in $Y$. Then $X$ is
[selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md) if and only if $Y$ is.

## Proof

*From $X$ to $Y$.* Apply [preservation by continuous maps with dense image](selectively-sequentially-pseudocompact-dense-images.md)
to $f$.

*From $Y$ to $X$.* Choose a right inverse $g:Y\to X$.
It is continuous since each open set in $X$ has the form $f^{-1}[V]$ with
$V$ open in $Y$, and $g^{-1}[f^{-1}[V]]=V$. Its range meets every nonempty
open set in $X$ by the same identity. Apply the result on dense images to $g$. $\blacksquare$
