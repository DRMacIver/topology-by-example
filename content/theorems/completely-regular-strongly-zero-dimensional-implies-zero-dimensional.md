---
name: Completely regular strongly zero-dimensional spaces are zero-dimensional
kind: implication
hypotheses: [completely-regular, strongly-zero-dimensional]
conclusion: zero-dimensional
status: lean
lean: TopologyByExample.zeroDimensional_of_completelyRegular_strong
---
## Statement

Completely regular strongly zero-dimensional spaces are zero-dimensional.

## Proof

Given a point $x$ in an open set $U$, choose a continuous real-valued
function $f$ with $f(x)=0$ and $f=1$ off $U$. A clopen set containing
the zero set of $f$ and missing that of $f-1$ contains $x$ and lies in $U$. $\blacksquare$
