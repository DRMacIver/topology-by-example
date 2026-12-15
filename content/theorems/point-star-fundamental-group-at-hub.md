---
name: Finite generation at the hub forces trivial fundamental groups on the branches
kind: general
concerns:
  operators: [point-star]
  properties: [finitely-generated-fundamental-group, finite-fundamental-group, torsion-free-fundamental-group]
status: lean
lean: TopologyByExample.PointStar.subsingleton_of_fg_hub
---
## Statement

Let $c$ be the hub of the [star of pointed copies](../operators/point-star.md)
$S(X)$. If $\pi_1(S(X),c)$ is finitely generated, then $\pi_1(X,x)$
is trivial for every $x\in X$.

## Proof

Fix $x$ and choose finitely many loops at $c$ representing generators.
Their images together form a compact set. The open spokes cover it, so
finitely many suffice. Choose a branch marked at $x$ outside those spokes.

The [retraction](point-star-retract.md) onto this branch takes $c$ to
$x$ and each of the chosen loops to the constant loop. But its induced
homomorphism onto $\pi_1(X,x)$ is surjective. Indeed, precede a loop in
the branch by a path from $c$ to the marked point and follow it by the
reverse path. The first path can stay at $c$ until its last instant, so
projection only adds constant pieces to the ends of the original loop.
Thus $\pi_1(X,x)$ is trivial. $\blacksquare$
