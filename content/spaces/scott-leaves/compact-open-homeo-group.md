---
value: true
status: lean
lean: TopologyByExample.ScottLeaves.compactOpen
---
Let $f$ be a homeomorphism and $f^{-1}(x)\in U$ with $U$ open.
Choose a basic neighbourhood $V$ of $x$ in $f(U)$. It has a least
point $z$ in the specialisation order, either an isolated leaf or
the least integer of the defining tail. Every open set containing
$z$ contains $V$.

Take $a=z$ for a leaf, and take a leaf over $z$ otherwise.
The compact-open condition $g(f^{-1}(a))=a$ defines a neighbourhood
of $f$. Then $g(U)$ contains $a$, and it also contains $z$. Indeed,
in the second case $g(f^{-1}(z))$ is an original point, since
homeomorphisms preserve the set of isolated points. Every neighbourhood
of this original point contains $a$, since every neighbourhood of $z$
contains $a$ and $g\circ f^{-1}$ fixes $a$. Choose a basic neighbourhood
there inside $g(U)$. Being an expanded tail containing $a$, it contains
$z$ as well.

It follows that $g^{-1}(V)\subseteq U$. This proves joint continuity
of inverse evaluation and hence continuity of inversion by compactness
of the sets in the compact-open tests. Composition is continuous by
[local compactness](../../theorems/private-extension-locally-compact.md). $\blacksquare$
