---
name: 'A subset of an ultrafilter closed extension is dense iff its trace on the core is large'
kind: general
concerns:
  operators: [ultrafilter-attachment]
  properties: [separable, hyperconnected]
status: lean
lean: TopologyByExample.CantorUltrafilter.dense_iff
---
## Statement

Let $E=R\sqcup\mathbb N$ be the
[ultrafilter attachment](../operators/ultrafilter-attachment.md)
with all of $R$ marked and with an ultrafilter $\mathcal U$ on
$\mathbb N$. A subset of $E$ is dense exactly when its trace on
$\mathbb N$ belongs to $\mathcal U$.

## Proof

*A large trace implies density.* It meets the large trace of every
nonempty open set.

*Density implies a large trace.* If the trace is small, its complement in $\mathbb N$ is a large
set, hence itself a nonempty open subset of $E$ missing the given set. $\blacksquare$
