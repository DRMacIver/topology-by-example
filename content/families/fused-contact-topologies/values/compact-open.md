---
property: compact-open-homeo-group
value: false
status: lean
lean: TopologyByExample.ContactRigid.FusedContact.not_compactOpen
---
We show that inversion is not continuous at the identity. Regard each
$u_n$ as a homeomorphism.

*Along $q$, $u_n$ tends to the identity.* The set $F$ is a countable set of
free ultrafilters, so
[compact sets are finite](../../../theorems/countable-ultrafilter-refinement-compact-sets.md).
Hence it suffices to show that, for each $x\in X$ and each open $V\ni x$, the
set $\{n:u_nx\in V\}$ belongs to $q$. This says that $q_{1,x}$ converges to
$x$. It does so in the coarse topology, and therefore also
[in the refinement](../../../theorems/ultrafilter-refinement-closures.md).

*Along $q$, $u_n^{-1}$ does not tend to the identity.* The set
$U=\{m\ne2\}$ belongs to every member of $F$, since $p$ contains $\{m=1\}$ and
the others contain $\{m=0\}$. So $U$ is open. It contains $z$ since $m(z)=0$, but
$m(u_n^{-1}z)=2$, so $u_n^{-1}z\notin U$ for every $n$. The homeomorphisms $e$
with $e(z)\in U$ form a neighbourhood of the identity containing no
$u_n^{-1}$. $\blacksquare$
