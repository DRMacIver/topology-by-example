---
value: true
status: lean
lean: TopologyByExample.DeletedTychonoffCorkscrew.totallySeparatedSpace
references:
  - {source: steen-seebach-2e, locator: 'Examples 90–91, item 7'}
---
Of two distinct points choose an ordinary point $x$, and write $z$ for
the other. Take a [compact neighbourhood](results/compact-neighbourhoods.md)
$K$ of $x$ in the two-ended corkscrew. The ambient space is Hausdorff and
[scattered](../tychonoff-corkscrew/scattered.md), so $K$ is compact
Hausdorff and totally disconnected. Such a space has a clopen basis.
In $K$ choose a clopen neighbourhood $V$ of $x$ contained in
$\operatorname{int}(K)\setminus\{z\}$, taking the interior in the full
space. Then $V$ is closed in the full space since $K$ is closed. It is
also open there since it is relatively open in $K$ and lies in its
interior. Intersecting $V$ with the deleted space gives a clopen set
containing $x$ and missing $z$. $\blacksquare$
