---
name: A bit invisible on a countable set of columns
order: 8
when: [variations]
status: lean
lean: TopologyByExample.PowerRows.flip
---
## Statement

Suppose $M$ admits [finite variations](../index.md). For every
countable set $D$ of columns and every column $x\notin D$ there
are two rows in $X_M$ that agree on $D$ and differ at $x$.

## Proof

Choose a common countable height distinguishing all columns of
$D\cup\{x\}$, by bounding the first differences of its pairs.
Apply the [finite changes result](changes.md) with the empty
condition and exceptional set $\{x\}$. $\blacksquare$
