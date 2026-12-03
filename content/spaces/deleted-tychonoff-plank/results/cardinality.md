---
name: Cardinality
status: lean
lean: TopologyByExample.OrdinalCardinalities.deletedTychonoff
order: 10
---
## Statement

The deleted Tychonoff plank has cardinality $\aleph_1$.

## Proof

The Tychonoff plank $T = [0, \omega_1] \times [0, \omega]$ has cardinality
$(\aleph_1 + 1)(\aleph_0 + 1) = \aleph_1$, giving $|D| \le \aleph_1$. Conversely, the row
$[0, \omega_1] \times \{0\}$ in $D$ contains a copy of $\omega_1$, giving $\aleph_1 \le |D|$.
Hence $|D| = \aleph_1$. $\blacksquare$
