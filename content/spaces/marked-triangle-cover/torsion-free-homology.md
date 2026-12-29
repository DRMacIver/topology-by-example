---
value: true
status: lean
lean: TopologyByExample.TriangleGroups.Marked.torsionFree
---
*First homology.* The [universal cover](results/covering.md)
identifies $\pi_1(X)$ with $\Pi$. By
[degree-one Hurewicz](../../theorems/degree-one-hurewicz.md)
the first homology group is $\Pi^{\mathrm{ab}}$. Lift the
abelianisation map through a surjection from a free abelian
group onto $\Pi^{\mathrm{ab}}$ using
[character lifting](results/characters.md). The lift factors
through $\Pi^{\mathrm{ab}}$, giving a section of the surjection.
Thus the first group embeds in a free abelian group.

*Lifting cycles.* Use the
[product of the two triangle complexes](../../theorems/triangle-product-homology.md).
Its augmented complex is exact, and $\Pi$ acts freely on the
product cells by the [covering construction](results/covering.md).
The [orbit complex](../../theorems/aspherical-orbit-complex.md)
therefore computes integral homology. It is finite since $\Pi$
has finite index in the product of the two reflection groups.
The zeroth homology is $\mathbb Z$ by path connectedness.
In degree four the homology embeds in the free group of
four-chains, and above degree four it vanishes.

It remains to lift every three-cycle and four-cycle modulo
$m>0$ to an integral cycle. Indeed, if $mz=\partial y$ for
an integral two-cycle or three-cycle $z$, then $y$ modulo $m$
is a cycle. With an integral cycle lifting it we can write
$y=y_0+my_1$ where $\partial y_0=0$, and cancel $m$ to obtain
$z=\partial y_1$.

Read the orbit coefficients upstairs. Adjacent chamber pairs
differ by a reflection in one coordinate. The coefficients
of a four-cycle are opposite across each such step, so they
are a single constant times the product $\epsilon$ of the two
parity signs. That constant lifts to an integer and $\Pi$
preserves parity in both coordinates.

For a three-cycle, each coefficient belongs to a prism, a
common face of successive chamber pairs. On a step from $x$
to $y$ multiply the coefficient by $\epsilon(x)$. The result
changes sign on reversal. The cycle equations give zero sum
around each vertex in either factor and around each square of
steps in different factors. Thus the
[chamber calculation](../../theorems/triangle-product-homology.md)
gives a function $p$ on all chamber pairs with values in
$\mathbb Z/m$ whose differences $p(x)-p(y)$ are these weights.

The function need not descend. Instead, for $g\in\Pi$,
$p(gx)-p(x)$ is constant in $x$ by invariance of the weights
and connectedness of the chamber graph. This constant is a
character of $\Pi$. [Lift it](results/characters.md) to an
integral character $\eta$. Lift $p$ arbitrarily on one
representative of each chamber-pair orbit, and extend by
$$
\widetilde p(gx)=\widetilde p(x)+\eta(g).
$$
This is well-defined by freeness. Its differences are invariant,
so after multiplying by the parity sign they give integral prism
coefficients downstairs. They satisfy all the cycle equations
since differences telescope around each vertex and square.
This supplies the remaining lift. $\blacksquare$
