---
value: true
status: lean
lean: TopologyByExample.RigidTreeLayer.rigid
---
The ultrafilters $u_x$ are chosen so that for distinct words $x$ and $y$ and every map $g \colon D \to D$, the image ultrafilter $g(u_x)$ differs from $u_y$. Let $f$ be a continuous injection of the space into itself, and suppose $f(x) = y \ne x$. The children $xd$ converge to $x$ along $u_x$, so their images $f(xd)$ converge to $y$ along $u_x$, and $f(xd) \ne y$ by injectivity. For a set $S \in u_y$, the word $y$ together with all words extending a child $ye$ with $e \in S$ is open. Let $g(d)$ be the letter $e$ such that $f(xd)$ extends $ye$, when there is one. Then for every $S \in u_y$, $g(d) \in S$ for $u_x$-almost every $d$, so $g(u_x) = u_y$, a contradiction. Hence every continuous injection of the space into itself is the identity, and in particular the space is rigid. $\blacksquare$
