---
value: true
status: lean
lean: TopologyByExample.StageInduced.acyclic
---
Write $C$ for the augmented integral singular chains of the
[weakly contractible covering space](aspherical.md).
They form a free resolution over the [fundamental group](results/fundamental-group.md)
$W$. Indeed the cover has trivial reduced homology by the Hurewicz
theorem, and the action on singular simplices is free. For $L\le W$
write $C_L$ for the chains modulo differences of $L$-translates.
Lifting simplices identifies $C_W$ with the chains of the quotient.

First $C_B$ has zero homology in positive degrees. To apply the
[argument for the shift kernel](../shift-labels/results/homology.md),
exhaust the countable set of cosets by increasing finite sets $I_m$.
At stage $m$ take the product of $H_m$ in the copies indexed by
$I_m$, trivial elsewhere. These stages exhaust $B$. Use the simultaneous
$a_m$ and $b_m$ on $I_m$ as conjugators, both in the next stage.
The conjugate by the first commutes with the stage and meets it
trivially. The second conjugates each element to its product with
the first conjugate, coordinate by coordinate. The same induction
on the degree therefore fills every positive cycle modulo $B$.

Also $C_K$ has zero homology in positive degrees. Restricting to
$K$ gives a free resolution, which computes the same homology
after taking coinvariants as the chains of the universal cover of
the [aspherical](../higman-four-block-complex/aspherical.md),
[acyclic](../higman-four-block-complex/acyclic.md) four-block complex.
Indeed lift the identity of the augmentation module between the
two resolutions in both directions by solving the boundary equations
on free generators. The same induction applied to differences gives
equivariant homotopies of both composites to the identities.

Let $q:W\to K\le W$ be the split projection. Lift the identity
of the augmentation module to a chain map $F:C\to C$ satisfying
$F(wx)=q(w)F(x)$ by the same procedure. Modulo $B$ the identity
map obeys this law too. Choose a homotopy $P$ from their difference
to zero modulo $B$, with $P(wx)=q(w)P(x)$ on the nose. In degree
zero fill $x-Fx$ on orbit representatives. In each subsequent degree
$x-Fx-P\partial x$ is a cycle modulo $B$ by the preceding equation,
so choose fillings modulo $B$ on representatives and extend by the
equivariance law. Normality of $B$ preserves the equations.

If $z$ represents a positive cycle modulo $W$, then $Fz$ is a cycle
modulo $K$ and bounds there. The term $P\partial z$ vanishes modulo
$W$. The homotopy equation now makes $z$ a boundary modulo $W$.
The space is [path connected](path-connected.md). $\blacksquare$
