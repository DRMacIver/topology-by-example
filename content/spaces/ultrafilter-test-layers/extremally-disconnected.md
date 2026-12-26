---
value: true
status: lean
lean: TopologyByExample.TestLayerColumns.extremallyDisconnected
---
Let $r:X\to Q$ equal the identity on $Q$ and $p$ on $B$. For $V$ open
in $Q$, the set $r^{-1}(V)=V\cup p^{-1}(V)$ is open, so $r$ is
continuous. For each open $U\subseteq X$,
$$
\overline U=r^{-1}\!\left(\overline{U\cap Q}^{\,Q}\right).
$$
Indeed, $r(U)=U\cap Q$ gives one inclusion by continuity.
If $r(x)$ is in the indicated closure, every open neighbourhood of $x$
meets $Q$ in an open neighbourhood of $r(x)$ and hence meets $U\cap Q$.
The formula gives an open set because
[ultrafilter spaces are extremally disconnected](../../theorems/ultrafilter-space-extremally-disconnected.md).
$\blacksquare$
