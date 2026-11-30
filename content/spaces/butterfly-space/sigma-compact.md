---
value: true
status: lean
lean: TopologyByExample.Butterfly.sigmaCompactSpace
---
The axis $L$ is the union of the sets $\{(a, 0) : |a| \le n\}$, $n \ge 1$, each the image of the
compact interval $[-n, n]$ under the map $a \mapsto (a, 0)$, which is continuous since
[the axis is a copy of the real line](results/axis-real-line.md); so each is compact. The open
half-plane $H$ is the union of the sets $[-n, n] \times [1/n, n]$, each compact in the Euclidean
topology, and so compact in $X$, since
[$H$ is a subspace of $X$ with its Euclidean topology](results/open-half-plane-euclidean.md). So
$X = L \cup H$ is a countable union of compact sets. $\blacksquare$
