---
value: false
status: lean
lean: TopologyByExample.WideLindelof.large
lean_proof: TopologyByExample.WideLindelof.large required_pos_ch
---
Every finite pattern occurs in $X$. Indeed, finitely many distinct
columns have pairwise distinct initial segments at some common
countable height. Prescribing the pattern on the corresponding
disjoint cones gives a realizable [condition](index.md).

For each nonempty member of a base choose a nonempty basic cylinder
in $X$ contained in it. Every column $x$ must occur among the finite
sets of columns specified by the chosen cylinders. To see this,
take a nonempty base member contained in $\{y\in X:y(x)=1\}$.
If its cylinder omitted $x$, the cylinder's pattern extended by
the bit $0$ at $x$ would occur in $X$, a contradiction.

There are $2^{\aleph_1}>\mathfrak c$ columns under the continuum
hypothesis, so no base of size at most $\mathfrak c$ suffices.
$\blacksquare$
