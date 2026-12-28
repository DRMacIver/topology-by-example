---
value: true
status: lean
lean: TopologyByExample.SplitOrdinal.hClosed
---
Different projections are separated by lifting disjoint open
neighbourhoods in $K$. The two poles have disjoint open sides, and
every leaf is clopen as a singleton, so the space is Hausdorff.

Fix an open cover and a side $i$. For each $t\in K$ choose a cover
member containing $t$ if $t<\omega_1$, or containing $p_i$ if
$t=\omega_1$. It contains all leaves on side $i$ over some open
neighbourhood $V_t$ of $t$, apart from finitely many exceptions.
By [compactness of $K$](../omega-one-plus-one/index.md), finitely
many $V_t$ cover $K$. The corresponding members cover all but finitely
many leaves of side $i$. Add members for the exceptions and repeat on
the other side. This gives a finite family whose union contains
every leaf, hence is dense by the [neighbourhood description](index.md).
The closures of these finitely many sets thus cover the space. $\blacksquare$
