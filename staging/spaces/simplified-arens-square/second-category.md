---
value: true
status: lean
lean: TopologyByExample.SimplifiedArensSquare.not_isMeagre_univ
---
Let $j : S \to X$ be the inclusion, where $S$ carries the Euclidean topology. It is continuous,
since the topology of $X$ is coarser than the Euclidean one (see the definition), and open: if
$V \subseteq S$ is open in the Euclidean topology and $v \in V$, a Euclidean square around $v$
inside $V$ is a basic neighbourhood $U_\varepsilon(v)$ of $v$ in $X$. A preimage of a nowhere dense
set under a continuous open map is nowhere dense: if $N \subseteq X$ is nowhere dense and $W$ is a
nonempty open subset of the closure of $j^{-1}(N)$, then $j(W)$ is a nonempty open subset of the
closure of $N$. So if $X$ were a countable union of nowhere dense sets, $S = j^{-1}(X)$ would be
one too. But $S$ is an open subset of the plane, hence locally compact Hausdorff, and so a Baire
space by the Baire category theorem: it is not a countable union of nowhere dense sets. So $X$ is
of second category. $\blacksquare$
