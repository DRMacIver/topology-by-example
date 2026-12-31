---
name: '$T_{1/2}$ spaces without nontrivial convergent sequences are aspherical'
kind: implication
hypotheses: [t-half, ~has-nontrivial-convergent-sequence]
conclusion: aspherical
status: lean
lean: TopologyByExample.THalfSpace.aspherical_of_no_sequence
---
## Statement

Every [$T_{1/2}$](../properties/t-half.md) space $X$ with no
[nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
is [aspherical](../properties/aspherical.md).

## Proof

Fix $x\in X$ and $n\ge 2$. Represent two elements of $\pi_n(X,x)$ by
continuous maps $f,g\colon [0,1]^n\to X$ sending the boundary to $x$.
Both maps have finite image. Indeed, if either had infinite image, choose
a sequence of points in the cube with pairwise distinct images under
that map. Since the cube is compact and metrizable, the sequence has
a convergent subsequence. Its image would be an injective convergent
sequence in $X$.

Let $K$ be the union of the two images. Each singleton in $K$ is open
or closed in $X$ and hence in $K$. Thus $K$ is
[aspherical](finite-t-half-imply-aspherical.md).
The maps represent the same element of $\pi_n(K,x)$. Applying the
homomorphism induced by the inclusion $K\hookrightarrow X$ shows that
the two original elements are equal. $\blacksquare$
