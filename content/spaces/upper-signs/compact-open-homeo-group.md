---
value: true
status: lean
lean: TopologyByExample.UpperSigns.compactOpen
---
Write $x\le y$ for extension up to reversal. Partition the unused
positions of $x$ into two infinite sets. For each part extend $x$
over that part in two ways, using a constant sign. Require a
homeomorphism $h$ to satisfy $h(z)\ge z$ at $x$ and the four
extensions. These are open conditions in the compact-open topology,
since each point has a [least open neighbourhood](alexandrov.md).

Choose representatives of $h(x)$ and of the images of the extensions
agreeing with $x$ on its domain. These choices are unique since $x$
has a labelled position. For each extension $y$, the image $h(y)$
extends both $y$ and $h(x)$ in this orientation. Thus a new label
of $h(x)$ would have to equal both signs. Hence $h(x)=x$.

By translation, prescribing the value of a homeomorphism at any
one point is an open condition. To control inverse evaluation at
$(f,x)$, require $h(f^{-1}(x))=x$ and let $x'$ vary above $x$.
Then $h^{-1}(x')\ge f^{-1}(x)$, giving continuity. This yields
continuous inversion by the compact-open adjunction. Composition
is continuous by local compactness, since the least open
neighbourhoods are compact. $\blacksquare$
