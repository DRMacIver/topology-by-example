---
name: 'Moving both Julia sets by one plane homeomorphism'
status: lean
lean: TopologyByExample.exists_planeMotion_juliaSet
order: 44
---
## Statement

Let $c\notin\partial M$ and $\varepsilon>0$. There is an $r>0$ such that
$D=B(c,r)$ misses $\partial M$ and a family of plane homeomorphisms $H_b$
for $b\in D$ with $H_c$ the identity. Both $H_b(z)$ and $H_b^{-1}(z)$
are jointly continuous, and $b\mapsto H_b(z)$ is holomorphic for each $z$.
Moreover
$$
H_b(J_c)=J_b,\qquad H_b(K_c)=K_b,
$$
and on $J_c$ one has $H_b\circ f_c=f_b\circ H_b$ and $|H_b(z)-z|<\varepsilon$.
The [quasiconformal dilatation](../../../theorems/quasiconformal-relative-distances.md)
of $H_b$ is at most $(1+t)/(1-t)$ with $t=|b-c|/r$.

## Proof

Extend the [holomorphic motion](holomorphic-motion.md) by Słodkowski's
extension theorem to a holomorphic motion of the entire plane on
the same disc, fixing infinity on the sphere. The extended motion is
by homeomorphisms, with jointly continuous evaluation and inverse
evaluation. In the parameter coordinate $(b-c)/r$ the Bers–Royden
bound gives the stated dilatation. The homeomorphisms already match
the Julia sets, so they [match the filled sets](../../../theorems/compacta-homeomorphism-frontier.md)
as well, by compactness and
[connectedness of the escaping sets](connectedness.md). $\blacksquare$
