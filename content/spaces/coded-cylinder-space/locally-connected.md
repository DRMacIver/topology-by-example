---
value: true
status: lean
lean: TopologyByExample.CodedCylinderSpace.locallyConnectedSpace
---
We use the specific coding and labelling in the formal definition. Its
pairing function gives $j(s)\ge |s|^2$. For every rational $a$ there is a
strictly increasing sequence of depths $n_i$ with height below $a$,
starting arbitrarily far out, such that $n_{i+1}\le n_i^2$. Indeed, fix a
label index $k$ of height $a-1$ and pair $k$ with consecutive sufficiently
large integers $m$. These depths are $m^2+k$.

Given $x\in B(U,a,F)$, let $N=n_0$ and take the union $V$ of all length
$N$ cylinders meeting $S_x$. This is the inverse image of the projection
of $S_x$ to the finite set of length $N$ words, so it is clopen.
Compactness of $S_x$ allows us to take $N$ large enough that $V\subseteq U$.
Also take $N$ larger than every depth in $F$. In $B(V,a,\varnothing)$
delete all words of depth below $N$ except $x$. The resulting open
neighbourhood $W$ lies in $B(U,a,F)$.

In any separation of $W$, two words whose supports intersect must lie on
the same side. Along a shared path there are arbitrarily deep supported
prefixes below both heights. These eventually belong to $W$ and to both
of the given words' neighbourhoods.

Fix a path $p\in V$. All its prefixes of length at least $N$ and height
below $a$ belong to $W$. For $n_i\le m\le n_{i+1}$, the supports of the
prefixes of lengths $n_i$ and $m$ intersect. Extend the length $m$ prefix
by zeros. Both coding positions are at least $m$, so this extension
omits both words from its code. Hence all the indicated prefixes lie on
the same side as the length $N$ prefix.

That prefix also begins a path in $S_x$. Some deep prefix of this second
path has height below $a$ and is supported by the path itself. Therefore
the length $N$ prefix lies on the same side as $x$. Every other word in
$W$ begins a path in its own support, so all of $W$ lies on that side.
$\blacksquare$
