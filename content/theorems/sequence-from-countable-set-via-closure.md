---
name: Approaching a limit from a countable set instead of its closure
kind: general
status: lean
lean: TopologyByExample.CompactHausdorff.mem_seqClosure_of_tendsto_countablyCompact_t5
concerns:
  properties: [countably-compact, completely-normal, t2]
---
## Statement

Let $D$ be a countable subset of a
[countably compact](../properties/countably-compact.md)
[completely normal](../properties/completely-normal.md)
[Hausdorff](../properties/t2.md) space. If a sequence in
$\overline D\setminus\{x\}$ tends to $x$, then a sequence in $D$ tends to $x$.

## Proof

The given sequence has infinite range, since a finite set is closed and
the range misses $x$. Pass to a subsequence $(p_n)$ of distinct terms.
Each strict tail together with $x$ is compact by convergence, hence
closed, so $p_n$ is outside the closure of its strict tail. The set
$P=\{p_n:n\in\mathbb N\}$ also satisfies
$\overline P\subseteq P\cup\{x\}$ by the same argument.

Enumerate the nonempty set $D$ by a sequence, allowing repetitions.
[Diagonal selection](completely-normal-diagonal-selection.md) gives a
sequence in $D$ whose cluster points all belong to
$\overline P\setminus P\subseteq\{x\}$. This sequence tends to $x$.
Otherwise it has a subsequence outside some open neighbourhood of $x$.
Countable compactness gives that subsequence a cluster point, necessarily
outside the neighbourhood and still a cluster point of the original
sequence in $D$. $\blacksquare$
