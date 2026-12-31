---
value: false
status: lean
lean: TopologyByExample.Alpha.NoethTower.not_sequential
---
The set $D=X\setminus\{\infty\}$ is sequentially closed.
A sequence in $D$ with finite range cannot converge to $\infty$
since [finite sets are closed](t1.md). A sequence with infinite
range meets some block infinitely by
[maximality](results/maximal.md), and its complement is a
neighbourhood of $\infty$ missed infinitely often.

But $D$ is not closed. Its preimage under the
[continuous ordinal test](results/interval.md) is $[0,\omega_1)$,
which is not closed in $[0,\omega_1]$.
$\blacksquare$
