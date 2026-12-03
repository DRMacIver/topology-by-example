---
value: true
status: lean
lean: TopologyByExample.DeletedTychonoffCorkscrew.totallySeparatedSpace
references:
  - {source: steen-seebach-2e, locator: 'Examples 90–91, item 7'}
---
Let $p$ and $q$ be two distinct points of the deleted Tychonoff corkscrew. Since $a^+$ is the
only non-ordinary point, at least one of $p$ and $q$ is an ordinary point; call that point $x$
and the other point $z$.

By the [existence of compact neighbourhoods of ordinary points](results/compact-neighbourhoods.md),
$x$ has a compact neighbourhood $K$ in the Tychonoff corkscrew. Because the Tychonoff corkscrew
is Hausdorff and [scattered](../tychonoff-corkscrew/scattered.md), the subspace $K$ is compact,
Hausdorff, and scattered, hence
[totally disconnected](../../theorems/scattered-t1-implies-totally-disconnected.md) and
therefore [zero-dimensional](../../theorems/t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional.md).
Writing $\operatorname{int}(K)$ for the interior of $K$ in the Tychonoff corkscrew, the set
$\operatorname{int}(K) \setminus \{z\}$ is an open neighbourhood of $x$ in $K$, so there is a
set $V \subseteq \operatorname{int}(K) \setminus \{z\}$ containing $x$ that is clopen in $K$.

Since $K$ is closed in the Hausdorff Tychonoff corkscrew, $V$ is closed in the Tychonoff
corkscrew; since $V$ is open in $K$ and contained in $\operatorname{int}(K)$, it is also open
in the Tychonoff corkscrew. Intersecting $V$ with the deleted Tychonoff corkscrew therefore
gives a clopen set containing $x$ and missing $z$. Taking this set if $x = p$, or its
complement if $x = q$, yields a clopen neighbourhood of $p$ not containing $q$. $\blacksquare$
