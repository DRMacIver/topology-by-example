---
name: Compact sets lie almost entirely in one support
order: 2
status: lean
lean: TopologyByExample.TowerFan.compact_bound
---
## Statement

For every compact subset $K$ of the [fan](../index.md) there is
an $i\in I$ such that $(K\cap I)\setminus A_i$ is finite.

## Proof

Each omission $S_{j,n}$ is closed, since it meets every support
in only finitely many points. It consists of isolated points,
so $K\cap S_{j,n}$ is compact and discrete, hence finite.
The fourth condition on the supports and omissions now applies
to $K\cap I$. $\blacksquare$
