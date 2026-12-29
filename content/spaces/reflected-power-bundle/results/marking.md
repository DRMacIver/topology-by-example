---
name: Three-torsion in a seventeen-sheeted cover
order: 9
status: lean
lean: TopologyByExample.TriangleGroups.Reflected.marking
---
## Statement

Let $K=\{g\in\Pi:\rho(g)2=2\}$. The projection $B'=U/K\to B$
has seventeen sheets, and $H_1(B';\mathbb Z)$ has an element
of order three.

## Proof

The action $\rho$ is transitive, so $K$ has index seventeen.
Passing from [the universal cover](base.md) to the quotient by
$K$ gives a seventeen-sheeted cover with fundamental group $K$.

Lift the action of $D'$ given by the
[original label](../../triangle-fibre-product-manifold/index.md)
$\lambda'$ to $L\times\mathbb Z/3$. Let $x$ add one to the
second coordinate over letter $2$, subtract one over $6$,
and preserve it elsewhere. Let $y$ preserve it everywhere.
Both special letters are fixed by $\lambda'(x)$, and they lie
in the same thirteen-cycle of $\lambda'(xy)$. Thus the lifts
satisfy $x^3=y^7=(xy)^{13}=1$ and define an action. All these
permutations commute with translation of the second coordinate.
Restricting along $K\to D'$ and reading the translation over
letter $2$ gives a character $\psi\colon K\to\mathbb Z/3$.

Put $w=(x^{-1}y^{-1}xy)^6$. On the seventeen letters the
[second label](labels.md) gives $\sigma(w)=1$, while
$\lambda'(w)$ carries $6$ to $2$. Hence $z=wxw^{-1}$ has
the same $\sigma$-label as $x$ and acts above $2$ by
subtracting one. Choose $a\in D$ with $\lambda(a)=\sigma(x)$.
Then $s=(a,x)$ and $t=(a,z)$ belong to $K$, with
$s^3=t^3$ but $\psi(s)\ne\psi(t)$. Consequently $st^{-1}$
has order three in the abelianisation, which is
[first homology](../../../theorems/degree-one-hurewicz.md). $\blacksquare$
