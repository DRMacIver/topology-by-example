---
name: Finite fundamental groups in pseudonormal D-spaces without converging injections
kind: implication
hypotheses: [van-douwen-d-space, pseudonormal, ~has-nontrivial-convergent-sequence]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.FinitePathContractions.finite_of_dSpace_pseudonormal
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
with no
[nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
has [finite fundamental groups](../properties/finite-fundamental-group.md).
In fact every path component is contractible.

## Proof

Every point specialises to a closed point by applying the
[neighbourhood assignment argument](non-t0-abelian-d-space-pseudonormal-fixed-point.md)
to its singleton closure.
Two distinct closed points have disjoint open neighbourhoods by
pseudonormality applied to their singletons.
Thus no point can specialise to two distinct closed points. Write
$r(x)$ for the unique closed specialisation of $x$.

Every path has finite image. Otherwise lift an injective sequence of
image points to the unit interval and pass to a convergent subsequence
there. Continuity gives an injective convergent sequence in the space.

Comparable points have the same value of $r$ by uniqueness. On a finite
path image, each fibre of $r$ is therefore relatively closed, being a
finite union of relative singleton closures. Its complement is closed
for the same reason. Connectedness makes $r$ constant on the image,
hence on each path component.

The point $r(x)$ belongs to the path component of $x$. Indeed the path
that stays at $x$ until its final instant and then jumps to $r(x)$ is
continuous, since every neighbourhood of $r(x)$ contains $x$. The same
jump contracts the entire component, since all of its points specialise
to $r(x)$. Thus the fundamental groups are trivial and in particular
finite. $\blacksquare$
