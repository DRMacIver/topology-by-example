---
name: The three different projections have non-Lindelöf product
status: lean
lean: TopologyByExample.ProjectiveParity.Family.not_lindelof_triple
order: 40
---
## Statement

The product $X_0\times X_1\times X_2$ fails to be Lindelöf.

## Proof

For each $\xi<\omega_1$ take the open set of triples whose
three code bits at $\xi$ have odd parity. These sets cover.
Indeed, choose an index above all three heights at which the
first marker projects to $x_0$ but the other two markers miss
$x_1,x_2$. Such a joint marking recurs cofinally by construction.

Conversely, for a countable set of indices choose a row of
height strictly above every listed index. Take the projections
of this one row as the three points. All the tested bits are
original letters and have even parity by the [table](../index.md).
Thus no countable subfamily covers. $\blacksquare$
