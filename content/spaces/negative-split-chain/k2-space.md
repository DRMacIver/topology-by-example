---
value: true
status: lean
lean: TopologyByExample.NegativeChain.generated
---
Suppose $U\subseteq X$ has open inverse image under all continuous
maps from compact Hausdorff spaces. Applying the test to maps into
$L$ followed by the inclusion proves $U\cap L$ open in $L$ by
[compact generation of $L$](../negative-split/k2-space.md).

Every sequence converging to a point of $U$ must eventually lie in
$U$, by applying the test to $\{0\}\cup\{1/n:n\ge1\}$ with its
Euclidean topology. The rays give countable neighbourhood bases
in $T$, so $U\cap T$ is open there. If $x\in U\cap L$, every
constant sequence at a point of $T$ converges to $x$, so $T\subseteq U$.
In either case $U$ is open in $X$. $\blacksquare$
