---
value: true
status: lean
lean: TopologyByExample.Spaces.RigidCompactCombAttachment.fixedPointProperty
---
## Proof

Let $K$ be the product of the [comb space](../comb-space/index.md) with $[0, 1]$, viewed as a subset of the cube $[0, 1]^3$. For every $\varepsilon > 0$ there is a continuous map $r$ from the cube $[0, 1]^3$ to $K$ that moves each point of $K$ by less than $\varepsilon$: collapse the teeth close to the limit tooth onto it, and near each of the finitely many remaining teeth lower the image to the base, slide it along the base and raise it on that tooth. If a continuous $f : K \to K$ had no fixed point, its displacement would have a positive minimum $\delta$ by compactness; take $r$ with $\varepsilon = \delta$; by Brouwer's theorem the map $f \circ r$ of the cube into $K \subseteq [0, 1]^3$ has a fixed point $z$, and then $r(z) \in K$ is moved by $f$ less than $\delta$, a contradiction. So $K$ has the fixed-point property, and the rigid attachment construction preserves it for compact metrizable spaces. $\blacksquare$
