---
name: "An upper bound for arc connectedness in terms of sequences on a dispersion set"
kind: general
concerns:
  properties: [arc-connected, has-countable-dispersion-set, cardinality-at-most-2-to-c]
status: lean
lean: TopologyByExample.ArcSize.bound
---
## Statement

If $X$ is arc-connected and $X\setminus D$ is totally disconnected,
then $|X|\le 2^{(|D|^{\aleph_0})}$.

## Proof

Send each point to the family of sequences from $D$ converging to it.
This [distinguishes the points](arc-dispersion-sequences.md) and the
power set of the set of sequences has cardinality $2^{(|D|^{\aleph_0})}$. $\blacksquare$
