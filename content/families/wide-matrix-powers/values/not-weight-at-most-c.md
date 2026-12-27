---
property: weight-at-most-c
value: false
when: [nonempty, ch]
status: lean
lean: TopologyByExample.PowerRows.weight
lean_proof: "TopologyByExample.PowerRows.weight m A h_ch"
---
The constant tuples give a copy of the row space, so it suffices
to bound its weight from below. In each nonempty base member choose
a nonempty cylinder contained in it. For any column $x$ there is
a base member inside the set where bit $x$ is one. Its chosen
cylinder has to restrict $x$, since otherwise [density](../results/density.md)
would give a row of that cylinder with bit zero at $x$.

The finite supports of these cylinders therefore cover all
$2^{\aleph_1}$ columns. Under CH this exceeds $\mathfrak c$, which
rules out a base of size at most $\mathfrak c$. $\blacksquare$
