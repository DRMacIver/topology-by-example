---
name: 'Relative neighbourhoods on a dense patch'
order: 28
status: lean
lean: TopologyByExample.RankedTrace.regular_patch
---
## Statement

Suppose $S$ is a regular subspace of $L(r)$ and $S$ is ordinarily
dense on an ordinary open set $U$. At each point of $S\cap U$,
every neighbourhood in $S$ contains a relative ordinary neighbourhood.

## Proof

Shrink the given neighbourhood to a closed neighbourhood $C$ in $S$.
Take a patch $V\setminus N$ at the point, with $V\subseteq U$ and
$S\cap(V\setminus N)\subseteq C$.
Then $S\cap V\subseteq C$. Otherwise a point of $(S\cap V)\setminus C$
has a patch $W\setminus M$ missing $C$. The intersection $V\cap W$
contains a nonempty ordinary open set missing $N\cup M$ by
[nowhere denseness](nowhere.md). This set meets $S$, a contradiction. $\blacksquare$
