---
name: Ultrafilter space of finite faces
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: "⟨by constructor!⟩"}
lean:
  type: TopologyByExample.UltrafilterFaces.Space
  module: TopologyByExample.Spaces.UltrafilterFaces
forms:
  subject: the ultrafilter space of finite faces
---
## Definition

Fix a free ultrafilter $\mathcal{U}$ on $\mathbb{N}$. Take all nonempty finite subsets of
$\mathbb{N}$ as points, called faces, and adjoin one more point $p$. Call the
singleton faces vertices. For $A \subseteq \mathbb{N}$, let $B(A)$ consist of all faces
contained in $A$, together with $p$ exactly when $A \in \mathcal{U}$.
These sets form a basis since $B(\mathbb{N})$ is the whole space and
$B(A) \cap B(C) = B(A \cap C)$.

## Description

Each face $s$ has a least open neighbourhood $B(s)$ consisting of its
nonempty subfaces. The two-element faces hold together the vertices of
each [connected basic neighbourhood](locally-connected.md).
Every neighbourhood of $p$ contains vertices, yet
[no sequence of faces converges to it](sequential.md).
Consequently [no path joins it to a face](path-connected.md).
