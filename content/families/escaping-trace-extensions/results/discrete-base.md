---
name: 'Two steps of the Cantor–Bendixson derivative'
order: 47
status: lean
lean: TopologyByExample.EscapingTraces.Data.second_derivative
---
## Statement

For discrete $X$, the second Cantor–Bendixson derivative of $Y$
is empty.

## Proof

The first derivative removes exactly the
[isolated integers](isolated.md). In what remains each $z_i$ is
isolated by a tail. At $x\in X$ take a basic open contained in
$\{x\}$ and containing $x$. Its patch contains no $z_i$, since
an ultrafilter containing $\{x\}$ converges to $x$. Thus each
remaining point is isolated. $\blacksquare$
