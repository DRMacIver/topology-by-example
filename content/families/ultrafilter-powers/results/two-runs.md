---
name: 'Keeping a common set of columns untouched'
order: 13
status: lean
lean: TopologyByExample.Canjar.run
---
## Statement

Suppose that at step $n$ of a construction, starting from any
state, one can move to a new state with a finite set of exceptions
in $\mathbb N$ avoiding any prescribed finite set. From any fixed
initial state there is a run for which the exceptions at every
step miss a single set $L\in p$.

## Proof

Start two runs at that state. At step $n$ first advance one run,
forbidding all exceptions recorded so far in the other. Then advance
the other, forbidding all exceptions recorded in the first, including
its latest step. Each forbidden set is finite. The two unions of
exceptions are disjoint, so at most one belongs to $p$. Take the
run whose union lies outside $p$, and let $L$ be its complement. $\blacksquare$
