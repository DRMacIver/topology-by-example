---
property: menger
value: false
when: [small-trace]
status: lean
lean: TopologyByExample.LeftDeletion.Line.not_menger
lean_proof: 'TopologyByExample.LeftDeletion.Line.not_menger h_small_trace'
---
Assume the [closed trace $T$](../results/trace.md) of the Cantor
staircase $c$ is small at every point. The function $c$ remains
continuous from the refined line into the ordinary line, and $c[T]$
contains every irrational in $(0,1/4)$.

For each rational $q$ consider
$$
(X_{\mathcal I}\setminus T)\cup\{x:c(x)\ge q\}.
$$
The complement of $T$ is open. At any $x\in T$ with $c(x)\ge q$
delete $T\cap(-\infty,x)$. This is allowed since the deletion is
small at $x$ and becomes closed on adjoining $x$. By monotonicity of
$c$ the remaining neighbourhood lies in the displayed set, proving
openness. Now apply the
[rational cuts obstruction](../../../theorems/rational-cuts-not-menger.md). $\blacksquare$
