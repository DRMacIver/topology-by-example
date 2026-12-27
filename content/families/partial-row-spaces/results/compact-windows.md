---
name: 'Compact windows for the full cube'
order: 7
when: [full]
status: lean
lean: TopologyByExample.InitialRows.compact_window
---
## Statement

If $D=2^L$, every window is compact.

## Proof

Let $a$ be the least length above all positions of a test $F$.
For $F=\varnothing$ this is the least element of $L$. The rows
passing the test form a closed subspace of the compact cube.
Taking the prefix of length $a$ is continuous, since the inverse
image of a window is empty or a cylinder. Thus the set of prefixes
of length $a$ passing the test is compact.

Given an open cover of the window, take finitely many members
covering these shortest prefixes. Every other prefix in the window
extends one of them and [is therefore covered](specialisation.md). $\blacksquare$
