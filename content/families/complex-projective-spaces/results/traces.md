---
name: The traces are powers of the trace in degree two
status: lean
lean: TopologyByExample.BlowUp.CP.trace
order: 3
---
## Statement

For a continuous $f:\mathbb{CP}^n\to\mathbb{CP}^n$, let $t$ be
the trace of $f_*$ on second rational homology. For $1\le k\le n$
the trace on $H_{2k}(\mathbb{CP}^n;\mathbb Q)$ is $t^k$.

## Proof

Apply the [trace formula for maps to complex projective space](../../../theorems/projective-trace-transfer.md)
to the identity map as the comparison map. Both required groups
are [one-dimensional](homology.md). $\blacksquare$
