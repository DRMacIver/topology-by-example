---
value: true
status: lean
lean: TopologyByExample.WindowCone.Concrete.cozero
---
## Proof

Given a [cozero set](../../glossary/zero-and-cozero-sets.md) $U$ in $X$,
we construct a disjoint cozero set $V$ for which $U\cup V$ is dense.
The construction uses the open cylinder $L\times(0,1)$, which is dense
in $X$ by the strip neighbourhoods at the apex and the product
neighbourhoods at height $1$.

*Exteriors in the line.* If $E=\{x:f(x)\ne 0\}$ for a continuous
$f:L\to\mathbb R$, then $E$ is the union of the compact sets
$\{x:|f(x)|\ge 1/n\}$ for $n\ge1$. Cover $E$ by countably many
closed intervals contained in $E$, taking finitely many closed
interval neighbourhoods to cover each compact set. Write $B$ for the
set of their endpoints. Cover $L\setminus\overline B$ by the
[countably many convex open sets](index.md) given by the order of $L$.
Any such set meeting $L\setminus\overline E$ misses $E$. Indeed, to
meet one of the closed intervals as well, it would contain an endpoint
by convexity. Since $B\subseteq E$, the exterior $L\setminus\overline E$
is exactly the union of the members of this cover missing $E$. Each
is σ-compact by [first countability and completeness of $L$](index.md).
Thus the exterior is σ-compact.

*Vertical intervals.* Take a countable base of open intervals $J$ in
$(0,1)$. For each $J$ let
$$
E_J=\{x\in L:(x,t)\in U\text{ for some }t\in J\}.
$$
By openness of $U$ it suffices to use rational $t$ in $J$. Each
horizontal section is cozero by continuity of $x\mapsto(x,t)$, and
a countable union of cozero sets is cozero. Indeed, given defining
functions $f_n$ for $n\in\mathbb N$, padding by zero if needed, the
uniformly convergent sum $\sum_n 2^{-n}\min(1,|f_n|)$ defines the union.
Hence $E_J$ is cozero in $L$.

Put
$$
V=\bigcup_J \bigl((L\setminus\overline{E_J})\times J\bigr).
$$
This is open and σ-compact, since the factors in each rectangle are
countable unions of compact sets. The full cone is
[compact](../../theorems/uniform-cone-compact.md) and
[Hausdorff](../../theorems/uniform-cone-t2.md), hence
[normal](../../theorems/compact-t2-implies-normal.md). As $X$ is open
in the cone, so is $V$. By [Urysohn's lemma](../../theorems/urysohns-lemma.md)
each compact piece of $V$ has a continuous function on the cone equal
to $1$ on the piece and $0$ outside $V$. Restricting to $X$ and taking
the countable union of their cozero sets shows that $V$ is cozero.

*Density.* By construction $V$ misses $U$. Any nonempty open set
missing $U$ contains an open rectangle $A\times J$ in the dense
cylinder, with $A$ nonempty and $J$ a basic interval. Then $A$ misses
$E_J$, so openness gives $A\subseteq L\setminus\overline{E_J}$.
This rectangle lies in $V$. $\blacksquare$
