---
value: true
status: lean
lean: TopologyByExample.Spaces.RigidCompactCombAttachment.fixedPointProperty
---
## Proof

Let $K$ be the product of the [comb space](../comb-space/index.md) with $[0, 1]$, viewed as a subset of the cube $[0, 1]^3$. For every $\varepsilon > 0$ there is a continuous map $r$ from the cube $[0, 1]^3$ to $K$ that moves each point of $K$ by less than $\varepsilon$: collapse the teeth close to the limit tooth onto it, and near each of the finitely many remaining teeth lower the image to the base, slide it along the base and raise it on that tooth.

*$K$ has the fixed-point property.* If a continuous $f : K \to K$ had no fixed point, its displacement would have a positive minimum $\delta$ by compactness. Take $r$ with $\varepsilon = \delta$. By Brouwer's theorem the map $f \circ r$ of the cube into $K \subseteq [0, 1]^3$ has a fixed point $z$, so $z = f(r(z)) \in K$, and then $f$ moves $r(z)$ to $z$, a distance less than $\delta$, a contradiction.

*The attachment has the fixed-point property.* For each $N$, the part of the space consisting of $K$ and the first $N$ attached trees is obtained from $K$ by attaching finitely many compact pieces with the fixed-point property, each at a single point, so it has the fixed-point property; it is also a retract of the whole space, by a retraction $\rho_N$ that leaves unchanged the coordinates belonging to the first $N$ trees. Given a continuous self-map $f$, the map $\rho_N \circ f$ restricted to this part has a fixed point $x_N$. By compactness a subsequence of $(x_N)$ converges to a point $x$, and since $\rho_N$ agrees with the identity on more and more coordinates as $N$ grows, $f(x) = x$. $\blacksquare$
