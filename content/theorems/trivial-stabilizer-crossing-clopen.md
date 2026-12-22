---
name: A point with trivial stabilizer moving across a clopen partition
kind: general
concerns:
  properties: [nontrivial-point-stabilizers, finite-homeomorphism-group, connected]
status: lean
lean: TopologyByExample.PointStabilizers.two_of_crossing
---
## Statement

Suppose $x\in X$ has [trivial stabilizer](../properties/nontrivial-point-stabilizers.md)
and a homeomorphism $g$ carries $x$ into a clopen set $U$ missing $x$.
The homeomorphisms of $X$ are precisely the identity and $g$.

## Proof

The stabilizer of $g(x)$ is also trivial, by conjugation.
Apply the [clopen set lemma](trivial-stabilizer-clopen-orbit-intersection.md)
first to $x$ and $U$, then to $g(x)$ and $X\setminus U$. Each side
contains at most one point of the orbit of $x$, so this orbit is
$\{x,g(x)\}$. Evaluation at $x$ is injective on the homeomorphism group
because the stabilizer is trivial. $\blacksquare$
