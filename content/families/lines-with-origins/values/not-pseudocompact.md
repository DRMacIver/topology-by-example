---
property: pseudocompact
value: false
when: [nonempty]
status: lean
lean: TopologyByExample.LineWithOrigins.not_pseudocompactSpace
---
The map $f$ sending $x \ne 0$ to $x$ and every origin to $0$ is continuous: for every $j$,
$f \circ \varphi_j$ is the identity of the real line, so $\varphi_j^{-1}(f^{-1}(V)) = V$ is open
for every open $V \subseteq \mathbb{R}$. Since $I$ is nonempty, there is an origin $0_i$, and
$f(\varphi_i(x)) = x$ for every real $x$, so $f$ is an unbounded continuous real function.
$\blacksquare$
