---
property: compact-open-homeo-group
value: true
status: lean
lean: TopologyByExample.ContactRigid.MarkedContact.compactOpen
---
Let $K=S\cup\{x_0\}$ and $U=\{m\ne2\}$. Then $K\subseteq U$, since
$m(x_0)=0$ and $m(y_n)=0$ for all $n$. The set $U$ belongs to every member of
$F$, since $p$ contains $\{m=1\}$ and the others contain $\{m=0\}$, as shown in
the proof that [all homeomorphisms come from $G$](../results/homeomorphisms.md).
So $U$ is open.

*$K$ is compact.* We show that every ultrafilter containing $K$ converges to a
point of $K$. This holds for a principal one. A free one contains $S$, so it
belongs to $F$. It converges to $x_0$ in the coarse topology, hence also
[in the refinement](../../../theorems/ultrafilter-refinement-closures.md).

*The identity is the only homeomorphism $e$ with $e(K)\subseteq U$.* Any other
homeomorphism is $x\mapsto g_nx$ for some $n$ with $g_n\ne1$, and
$m(g_ny_n)=2$.

By the theorem that
[such a pair $K,U$ makes the homeomorphism group discrete](../../../theorems/compact-open-single-test.md),
the homeomorphism group is a topological group in the compact-open topology.
$\blacksquare$
