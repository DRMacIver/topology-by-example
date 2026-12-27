---
name: 'Moving children before forming the patches'
order: 15
status: lean
lean: TopologyByExample.IsolatedTwins.before_selective
---
## Statement

Take $A$ inside the [reserved codes](../../paired-cantor-patches/results/reserve.md).
Replace every child $(a,1)$ with $a\notin A$ by $(a,0)$ in the
scheduled branches, leaving all other children in place. Form
the patches and restrict to $K$. Then $K$ is selective.

## Proof

The move preserves codes, so the clopen blocks and their
convergence to the parent code are unchanged. A child code that
is itself a centre still comes from an earlier stage. Thus the
[well-founded patch construction](../../paired-cantor-patches/results/patches.md)
applies. Both patches at each reserved code remain singletons.

For $E_n\subseteq K$ with uncountable common projected closure
use the [repeated request](lower.md). The lower twin's children
in this request all belong to $K$ already, hence remain fixed.
Their codes still converge in the prescribed blocks, so they
converge to the lower twin in the modified system. The lower
twin belongs to $K$. $\blacksquare$
