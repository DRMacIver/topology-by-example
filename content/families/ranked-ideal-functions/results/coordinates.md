---
name: 'Difference coordinates'
order: 5
status: lean
lean: TopologyByExample.IdealPoint.System.functionModel
---
## Statement

The map
$$
 f\longmapsto \left(f(p),(f(d)-f(p))_{d\in D}\right)
$$
embeds $C_p(X,G)$ into $G^{\{p\}\cup D}$. Its image contains every
finitely supported tuple and each of its points has countable support.

## Proof

The inverse adds the first coordinate on the right to each of the
other coordinates. Both operations are continuous coordinate by
coordinate. Finite exceptions to the value at $p$ preserve continuity.
For the converse bound, use a countable neighbourhood base at the
identity of $G$. The labels whose differences fall outside one
such neighbourhood form a small set. Their countable union contains
the full support away from $p$. $\blacksquare$
