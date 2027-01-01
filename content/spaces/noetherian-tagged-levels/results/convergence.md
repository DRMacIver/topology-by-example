---
name: 'Convergence at any point'
order: 1
status: lean
lean: TopologyByExample.TaggedLevels.Blocks.converges
---
## Statement

A set $A\subseteq\mathbb N$ converges to $x$ if and only if
$A\cap C_f$ is finite for every $f\in S$ with $x\notin C_f$.
Here convergence means that every neighbourhood of $x$ contains
all but finitely many points of $A$.

## Proof

*Finite intersections suffice.* Each neighbourhood contains the
complement of a finite union of traces and singletons missing $x$.
Under the stated condition this union meets $A$ in a finite set.

*Convergence forces finite intersections.* Whenever $x\notin C_f$,
the complement of $C_f$ is itself a neighbourhood of $x$, so it
contains all but finitely many points of $A$. $\blacksquare$

At a point outside all the traces, this is exactly the
[convergence test at $0$ in the tagged level space](../../tagged-level-space/results/convergence.md).

Every set converges to $x$ precisely when $x$ belongs to all the
traces. In that case the test is vacuous. If a trace misses $x$,
the trace itself fails the test because it is infinite.
