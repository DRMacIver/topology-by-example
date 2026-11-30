---
name: No continuous injection into the line
status: lean
lean: TopologyByExample.Circle.not_injective_of_continuous
order: 4
---
## Statement

No continuous map $f : S^1 \to \mathbb{R}$ is injective.

## Proof

By the theorem that [every continuous real function on the circle agrees at some
pair of antipodal points](antipodal-points.md), there is $z$ with $f(-z) = f(z)$.
Since $|z| = 1$, $z \ne 0$ and so $-z \ne z$. So $f$ is not injective.
$\blacksquare$

In particular the circle is homeomorphic to no subspace of the real line, such as
an interval: a homeomorphism onto a subspace, followed by the inclusion, would be a
continuous injection into $\mathbb{R}$.
