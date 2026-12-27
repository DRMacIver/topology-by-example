---
name: 'A contraction with bounded horizontal support'
order: 37
status: lean
lean: TopologyByExample.JonesGraph.Example.splice
when: [additive]
---
## Statement

Suppose the Jones graph $X$ is additive. Write $\pi$ for first
projection. Let $a<b<c<d$ and let $q(x)=z+rx$ with $z\in\mathbb R$
and rational $0<r\le1$. If $q$ maps $[b,c]$ into itself, there
is a homeomorphism of $X$ acting on first coordinates by $q$ on
$[b,c]$ and by the identity off $(a,d)$.

## Proof

*Lattice operations.* Each translation and each positive rational
dilation of the axis lifts to a homeomorphism of the [additive
graph](../values/admits-topological-group-structure.md).
The pointwise maximum of two increasing maps with such lifts also
has a lift. Paste the two homeomorphisms on the closed sets where
one or the other first coordinate is larger or equal. They agree
in case of equality since $\pi$ is injective. The inverse is the
pointwise minimum of the two inverses, which is continuous by the
same pasting argument. The same proof works for a minimum.

*The two transitions.* Choose a rational $R>1$ large enough that
$$
L(x)=a+R(x-a),\quad M(x)=d+R(x-d)
\qquad\text{satisfy}\qquad L(b)>d,\quad M(c)<a.
$$
Use the horizontal map
$$
\max\bigl(\min(q,\max(\mathrm{id},L)),\min(\mathrm{id},M)\bigr).
$$
On $[b,c]$ it equals $q$ because $L>d$ and $M<a$ there.
On $x\le a$ we have $L(x)\le x\le q(x)$, and on $x\ge d$ we
have $q(x)\le x\le M(x)$. Hence it is the identity on both outer
rays. $\blacksquare$
