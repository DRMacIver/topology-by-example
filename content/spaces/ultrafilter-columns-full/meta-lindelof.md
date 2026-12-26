---
value: false
status: lean
lean: TopologyByExample.UltrafilterColumns.not_metaLindelof
---
For any open refinement of the cover by rows and columns, assign each
member to a row or column containing it. Write $W_a$ for the union of
the members assigned to $\widehat C_a$. Every point of $\widehat C_a$
outside the rows lies in $W_a$, since there it belongs to
[only one column](subparacompact.md). Hence $\widehat C_a\setminus W_a$
is a compact set covered by the open rows. Finitely many rows suffice,
so from some row $f(a)$ onwards, every point of $\widehat C_a$ on a
row lies in $W_a$.

There are uncountably many labels with a common $f(a)=n$ and a common
prefix of length $n$. Choose $c$ with that prefix and a sequence $z$
which is not constantly $c$. The principal ultrafilter at $(n,c,z)$
lies in $W_a$ for all these labels. Distinct assignments require
distinct refinement members, contradicting point-countability.
$\blacksquare$

In particular $X$ is
[not metacompact](../../theorems/metacompact-implies-meta-lindelof.md).
