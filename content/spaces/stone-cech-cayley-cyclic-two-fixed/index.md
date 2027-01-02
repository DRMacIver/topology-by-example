---
name: Stone–Čech compactification of a network with two homeomorphisms
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.CayleyStoneCech.not_rigid, lean_proof: "not_subsingleton_iff_nontrivial.1 fun _ ↦ TopologyByExample.CayleyStoneCech.not_rigid 1 ⟨fun _ ↦ Homeomorph.ext fun _ ↦ Subsingleton.elim _ _⟩"}
lean:
  type: TopologyByExample.CayleyStoneCech 1
  module: TopologyByExample.Spaces.CayleyStoneCech
forms:
  subject: the Stone–Čech compactification of a network with two homeomorphisms
---
## Definition

Let $G=\{1,s\}$ be the group of order two, and let $V=G\cup\{o\}$ for an additional vertex $o$. For $g\in G$ let $T_g\colon V\to V$ be the multiplication by $g$ on $G$, with $T_g(o)=o$. For every $g\in G$, every $v\in\{s,o\}$ and every $j\in\mathbb N$
take an edge from $g$ to $T_g(v)$ with the label $(v,j)$.

Assign distinct numbers $t\in(0,1]$ to the labels. Each edge is a copy of the compact [rigid square](../rigid-square/index.md) $K$. The point $p(t)=(0,t)$ of its base square is identified with the source of the edge and $p(0)=(0,0)$ with its target, where $t$ belongs to the label.
Fix a metric $d$ on $K$ and an embedding $q$ of $K$ into the Hilbert cube. For a point $x$ of an edge put
$$
u=\frac{d(x,p(t))}{d(x,p(t))+d(x,p(0))},\qquad w=\min(u,1-u).
$$
The *network* $X$ is the union of the edges. Its topology is induced by three maps.

- The map to $[0,1]^V$ has the value $1-u$ at the source of the edge, $u$ at its target and $0$ at the other vertex.
- The map to the uniform cube over the set of edges has the value $w$ at the edge that contains $x$, and $0$ elsewhere.
- The map to the Hilbert cube, with the product topology, has the value $w\,q(x)$.

The space is the [Stone–Čech compactification](../../glossary/stone-cech-compactification.md) $\beta X$.

## Description

The network $X$ is a connected separable metrizable space with exactly [two homeomorphisms](results/network.md). One of them exchanges the vertices $1$ and $s$, and both fix $o$. The space $\beta X$ is [compact](compact.md),
[connected](connected.md) and [not metrizable](metrizable.md). Its homeomorphisms are the extensions of those of $X$. So its homeomorphism group has [order two](finite-homeomorphism-group.md), and [every homeomorphism has a fixed point](homeomorphism-fixed-point-property.md).
