---
name: 'Absorbing the complement of a clopen neighbourhood'
kind: general
concerns: {properties: [compact, t2, first-countable]}
status: lean
lean: TopologyByExample.SplitPower.HasCopies.clopen
---
## Statement

Let $X$ be first countable, compact and Hausdorff. Suppose that
every nonempty open set contains an open copy of $X$. If
$U\subseteq X$ is clopen and contains a nonisolated point, then
$U$ is homeomorphic to $X$.

## Proof

Take a nonisolated $p\in U$ and a decreasing countable open
neighbourhood base $(V_n)$ at $p$ inside $U$. Choose disjoint
open copies $X_n$ of $X$ in $V_n$ avoiding $p$, one at a time.
Each copy is closed by compactness, so removing finitely many
earlier copies from $V_n$ leaves a neighbourhood of $p$.
Deleting $p$ still leaves a nonempty open set.

Write $C=X\setminus U$ and let $C_n$ be its copy in $X_n$. Send
$C$ homeomorphically onto $C_0$ and each $C_n$ onto $C_{n+1}$.
Fix all remaining points. This gives a bijection from $X$ to
$U$ continuous on each of the displayed clopen pieces. Away
from $p$ a neighbourhood misses all but finitely many pieces,
so continuity there follows by pasting. At $p$ the images of
all sufficiently late pieces lie in any prescribed neighbourhood.
Remove the finitely many earlier pieces from that neighbourhood
to obtain continuity at $p$. Compactness and Hausdorffness finish
the proof. $\blacksquare$
