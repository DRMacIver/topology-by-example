---
value: true
status: lean
lean: TopologyByExample.PuncturedColumns.countablyPracompact
---
Consider a sequence $(n_i,k_i)$ in the
[dense set of isolated points](dense-isolated-points.md).
View the column numbers $n_i$ as principal ultrafilters in the
[Stone–Čech compactification](../stone-cech-naturals/index.md).
They have a cluster point $q\ne p$ there. Indeed, if their only
cluster point were $p$, [compactness](../stone-cech-naturals/compact.md)
would force convergence to $p$. The compactification is
[extremally disconnected](../stone-cech-naturals/extremally-disconnected.md)
and [Hausdorff](../stone-cech-naturals/t2.md), hence
[sequentially discrete](../../theorems/extremally-disconnected-t2-implies-sequentially-discrete.md).
Convergence to a free ultrafilter is therefore impossible.

If $q$ is principal, the sequence visits one column infinitely
often. That column together with its end is compact, so a cluster
point exists. If $q$ is free, every $A\in q$ contains $n_i$ for
infinitely many $i$. Thus every $U_A$ with $A\in q$ contains
infinitely many terms and $a_q$ is a cluster point. $\blacksquare$
