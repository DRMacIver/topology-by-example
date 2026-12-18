---
value: true
status: lean
lean: TopologyByExample.KannanFan.countableMaps
---
Write $X=K\cup\{p\}$ and let $q:X\to K$ fix $K$ and send $p$ to
$+\infty$. This projection is continuous because each sequence of roots
$r_{nk}$ with $n$ fixed converges to $+\infty$.

For any continuous $f:X\to X$, the composite $q\circ f|_K$ is
[constant or the identity](../kannan-rajagopalan-hart/countable-endomorphisms.md).
In the constant case $f(K)$ lies in a fibre of $q$. Each fibre is
finite and [discrete](t1.md), so [connectedness of $K$](../kannan-rajagopalan-hart/connected.md)
makes $f|_K$ constant. In the identity case $f$ fixes every point of $K$
except possibly $+\infty$. Thus the composite and the two values
$f(p),f(+\infty)$ determine $f$. Each has only countably many choices.
$\blacksquare$
