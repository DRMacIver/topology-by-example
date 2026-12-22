---
name: Trivial point stabilizers in a space with a nonsingleton indiscrete fibre
kind: general
concerns: {properties: [t0, nontrivial-point-stabilizers]}
status: lean
lean: TopologyByExample.IndiscreteFibres.trivial_stabilizer_iff
---
## Statement

Let $p:Y\to X$ exhibit $Y$ as a space with
[indiscrete fibres](indiscrete-fibres-prescribed-sizes.md)
of sizes $m_x$ over a [T₀ space](../properties/t0.md) $X$.
Suppose $Y$ fails to be T₀.

Some point of $Y$ has
[trivial stabilizer](../properties/nontrivial-point-stabilizers.md)
if and only if exactly one fibre is a pair, every other fibre is
a singleton, and the identity is the only homeomorphism of $X$
preserving the size of each fibre.

## Proof

Suppose only the identity fixes $y\in Y$. Each transposition
within a fibre gives a homeomorphism, so each must move $y$.
There is at least one nonsingleton fibre, as $Y$ fails to be T₀.
It must contain $y$ and one other point, and every other fibre
must be a singleton.

Any homeomorphism of $X$ preserving fibre sizes
[lifts](indiscrete-fibres-fixed-points.md) to one of $Y$.
The lift preserves the unique pair. Composing with the
transposition of that pair if necessary gives a lift fixing $y$.
This lift is the identity, hence so is the original homeomorphism.

Conversely, under the stated conditions every homeomorphism
of $Y$ preserves each fibre. A homeomorphism fixing either
member of the pair then fixes every point. $\blacksquare$
