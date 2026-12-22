---
value: true
status: lean
lean: TopologyByExample.Particles.fixed
---
Every nonempty chain in the [specialization order](results/order.md)
has a supremum and an infimum. For the supremum take the union
of the particle sets. A particle is live there exactly when it is live throughout
the chain. Any two particles in the union occur together in
some member, so their positions are compatible. For the infimum
take the intersection, keeping a particle live if it is ever live.
Indeed, each particle live in some member is live in every smaller
member and present in every larger one. The two bounds are optimal
by the description of the order.

If $g$ is monotone and $a\le g(a)$, then $g$ has a fixed point.
For a nonempty chain of points satisfying $x\le g(x)$, its supremum
$s$ satisfies $s\le g(s)$ since $x\le g(x)\le g(s)$ throughout the
chain. Zorn's lemma gives a maximal such point $z$. As
$g(z)\le g(g(z))$, maximality gives $g(z)=z$. Reversing the order
gives the same conclusion from $g(a)\le a$.

Let $F$ freeze all particles, and write $e$ for the empty
configuration. Both $F$ and any continuous self-map $f$ are
monotone, the latter because continuous maps preserve specialization.
Since $e\le F(f(e))$, the point $f(e)$ lies below its image under
$f\circ F$. Take a fixed point $z$ of this composite. Now
$z\le F(z)$, so $f(z)\le f(F(z))=z$. The reversed argument gives a
fixed point of $f$. $\blacksquare$
