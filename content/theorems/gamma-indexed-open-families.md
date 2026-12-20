---
name: Choosing labelled open sets with eventual membership
kind: general
concerns:
  properties: [omega-lindelof]
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaGamma.diagonal
---
## Statement

Suppose each open [$\omega$-cover](gamma-and-omega-covers.md) of $X$
contains a $\gamma$-cover. For each $n\in\mathbb N$ let $(U_{n,i})_{i\in I_n}$
be open sets such that every finite subset of $X$ lies in one of them.
There are labels $i_n\in I_n$ for which every $x\in X$ belongs to
$U_{n,i_n}$ for all sufficiently large $n$. Whole-space members and
repeated sets are allowed.

## Proof

In row $n$, repeat a label giving $X$ if there is one. Otherwise the
range is an open $\omega$-cover. Choose labels giving a sequence of
distinct members of a $\gamma$-subcover. In either case each point belongs
to all but finitely many terms of this row. Apply the
[diagonal selection argument](gamma-cover-diagonal-selection.md)
to the resulting array and read back the labels. $\blacksquare$
