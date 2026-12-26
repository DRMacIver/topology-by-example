---
value: true
status: lean
lean: TopologyByExample.TailFan.omegaRothberger
lean_proof: TopologyByExample.TailFan.omegaRothberger (TopologyByExample.TailFan.exists_dominating required_pos_ch).choose_spec
---
## Proof

First prescribe
any countable set of points and add the tip and all nodes. Given a
sequence of ω-covers, at stage $n$ choose one member containing the
first $n$ points of this enumeration and all nodes of length $n$ in
rows $k\le n$. The largest threshold needed at these finitely many
nodes defines a function of $n$. Except for countably many branches,
each $w_b$ eventually dominates that function. Every leaf of the
corresponding columns therefore belongs to every sufficiently late
selection. The same holds for the prescribed points.

Now split the sequence of covers into countably many infinite rows.
Apply this procedure in each row, prescribing all the exceptional
points from earlier rows. In every sufficiently late row a given
point belongs to all sufficiently late selections. This suffices
to cover any finite set by a single selection. $\blacksquare$
