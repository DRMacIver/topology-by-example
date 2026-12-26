---
name: 'Weight of the finite powers'
order: 11
status: lean
lean: TopologyByExample.PengWuPowers.weight_power
when: [power]
---
## Statement

For $n\geq0$ and $k>0$ the weight of $G_n^k$ is $\aleph_1$.

## Proof

Restrict finitely many row entries to rational open intervals.
There are at most $\aleph_1$ such basic sets. Every base is a
network, so the [network weight](network-weight.md) is a lower bound. $\blacksquare$
