---
name: Sequential countably compact completely normal Hausdorff spaces are Fréchet–Urysohn
kind: general
status: lean
lean: TopologyByExample.CompactHausdorff.frechetUrysohn_of_sequential_countablyCompact_t5
concerns:
  properties: [countably-compact, completely-normal, sequential, t2, frechet-urysohn]
---
## Statement

Every [sequential](../properties/sequential.md)
[countably compact](../properties/countably-compact.md)
[completely normal](../properties/completely-normal.md)
[Hausdorff](../properties/t2.md) space is
[Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Fix a set $A$ and let $S$ consist of all limits of sequences in $A$.
Suppose a sequence $(u_n)$ in $S$ tends to $x$. If any $u_n=x$, then
$x\in S$. Otherwise, for each $n$ take a sequence in $A$ tending to $u_n$.
The union $D$ of the ranges of these sequences is countable, and
$u_n\in\overline D\setminus\{x\}$ for every $n$. By
[diagonal selection](sequence-from-countable-set-via-closure.md) some
sequence in $D$ tends to $x$, so again $x\in S$.

Thus $S$ is sequentially closed. Sequentiality makes $S$ closed, and
$A\subseteq S$ by constant sequences. Therefore $\overline A\subseteq S$.
$\blacksquare$
