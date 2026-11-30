---
name: The axis is a closed copy of the real line
status: lean
lean: TopologyByExample.Butterfly.isClosedEmbedding_axisPt
order: 3
---
## Statement

The map $e : \mathbb{R} \to X$, $e(x) = (x, 0)$, is a homeomorphism of the real line onto the
$x$-axis $L$ with its subspace topology, and $L$ is closed in $X$.

## Proof

The map $e$ is continuous: given $x$ and $\varepsilon > 0$, it maps the interval
$(x - \varepsilon, x + \varepsilon)$ into $B_\varepsilon(x)$, since for $0 < |a - x| < \varepsilon$
the point $(a, 0)$ satisfies $0 < \varepsilon |a - x|$. The map $f : X \to \mathbb{R}$,
$f(a, b) = a$, is continuous, since
[the topology of $X$ is finer than the Euclidean one](finer-than-euclidean.md), and $f(e(x)) = x$
for every $x$. So $e$ is injective, and its inverse on $L$ is the restriction of $f$, which is
continuous; hence $e$ is a homeomorphism onto $L$. The complement of $L$ is $H$, which is open,
since [it is an open subspace](open-half-plane-euclidean.md). $\blacksquare$
