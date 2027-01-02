---
name: Torus split along a linear foliation of transcendental slope
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.TranscendentalSplitTorus.not_torsion, lean_proof: "not_subsingleton_iff_nontrivial.1 fun _ ↦ TopologyByExample.TranscendentalSplitTorus.not_torsion ⟨fun _ ↦ ⟨1, one_pos, Subsingleton.elim _ _⟩⟩"}
lean:
  type: TopologyByExample.TranscendentalSplitTorus
  module: TopologyByExample.Spaces.SplitTorus.Properties
forms:
  subject: the torus split along a linear foliation of transcendental slope
---
## Definition

Fix a transcendental number $\alpha$ with $0<\alpha<1$. Let $T=\mathbb R^2/\mathbb Z^2$, and let
$$
v\colon\mathbb R\to T,\quad v(s)=(s,\alpha s),\qquad u\colon\mathbb R\to T,\quad u(t)=(0,t).
$$
These are continuous homomorphisms. The *leaves* of $T$ are the cosets $z+v(\mathbb R)$.

The points of the space $X$ are the pairs $(z,i)$ with $z\in T$ and a *side* $i\in\{+,-\}$. We call $(z,+)$ the *upper side* and $(z,-)$ the *lower side* of $z$. For $\varepsilon>0$ let $B_\varepsilon(z,+)$ be the set of all
$$
(z+v(s)+u(t),j)\qquad\text{with }|s|<\varepsilon,\ 0\le t<\varepsilon,\ \text{and }j=+\text{ if }t=0 .
$$
Similarly $B_\varepsilon(z,-)$ consists of all $(z+v(s)+u(-t),j)$ with $|s|<\varepsilon$, $0\le t<\varepsilon$, and $j=-$ if $t=0$. A set is open if it contains for each of its points $(z,i)$ a set $B_\varepsilon(z,i)$ with $\varepsilon>0$.

The sets $B_\varepsilon(z,i)$ are themselves open. To see this for $i=+$, let $(w,j)\in B_\varepsilon(z,+)$ with $w=z+v(s)+u(t)$ as above. If $t>0$, then $B_\delta(w,j)\subseteq B_\varepsilon(z,+)$ for $\delta=\min(\varepsilon-|s|,\varepsilon-t,t)$. If $t=0$, then $j=+$, and $B_\delta(w,+)\subseteq B_\varepsilon(z,+)$ for $\delta=\varepsilon-|s|$. The case $i=-$ follows in the same way with $u(-t)$ in place of $u(t)$.
So these sets form a base. The projection $X\to T$ is continuous, because $v$ and $u$ are continuous and $v(0)=u(0)=0$.

## Description

The space arises from the torus by splitting every leaf into an upper and a lower copy. A neighbourhood of an upper side contains a piece of the upper copy of the leaf and both sides of all points slightly above it. The space is a
[compact](compact.md) [Hausdorff](t2.md) [connected](connected.md) space that is [not metrizable](metrizable.md).

It is [homogeneous](homogeneous.md), by translations and the reflection of $T$. But [not every pair of points can be exchanged](bihomogeneous.md). The reason is that [continuous maps of $X$ act on the set of leaves by affine maps](results/affine-action.md). For a homeomorphism that preserves
upper sides and a transcendental slope, this affine map must be a translation.
