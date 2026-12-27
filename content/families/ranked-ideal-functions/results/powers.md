---
name: 'Countable powers and regrouping of values'
order: 3
status: lean
lean: TopologyByExample.IdealPoint.System.lindelof_power
---
## Statement

If the ideal $\mathcal I\subseteq 2^D$ is Lindelöf and $Y$ is
second countable, then every countable power of $C_p(X_{\mathcal I},Y)$
is Lindelöf.

## Proof

For a countable set $J$, identify a family $(f_j)_{j\in J}$ with
the map $x\mapsto(f_j(x))_{j\in J}$. Continuity is checked
coordinatewise, and the identification and its inverse just reorder
the point evaluations. The [binary test](lindelof-test.md) applies
to the second countable target $Y^J$. $\blacksquare$
