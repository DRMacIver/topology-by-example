---
value: true
status: lean
lean: instance
---
## Proof

The two connected trees share their apexes, so their union is connected.
Call an index set large if it belongs to the common ultrafilter.
Delete the apexes indexed by any large set $D$. We may first spare one
fixed index, since removing a singleton from $D$ leaves it large.

The remaining parts of the [fan test tree](../fan-test-tree/biconnected.md)
and the [uniform tree](../uniform-bridge-tree/biconnected.md) are totally
disconnected. Retract the punctured union onto the remaining fan test tree.
Fix this tree pointwise. On the uniform tree label each surviving apex
by itself and give each deleted apex the spared label for the recursion.
A child on row $i$ inherits its parent's label if $i\in D$, and otherwise
receives the label of apex $i$.

This is continuous on the remaining uniform tree. Each surviving row
is constant, as is each punctured row, and at every surviving vertex
the feet in all rows indexed by $D$ have the vertex's label.
The two maps agree on the surviving apexes and their domains are closed
in the punctured union.

A connected subset maps to a single point. Its fibre is either a singleton
or contained in the remaining uniform tree, so the subset is itself a
singleton. Thus each nondegenerate connected subset of the original space
meets the apexes in a large set of indices, since otherwise its complement
among the indices would be large. Two such subsets must share an apex. $\blacksquare$
