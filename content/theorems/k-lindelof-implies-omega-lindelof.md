---
name: Every $k$-Lindelöf space is $\omega$-Lindelöf
kind: implication
hypotheses: [k-lindelof]
conclusion: omega-lindelof
status: lean
lean: TopologyByExample.CoverGames.omega_of_kLindelof
lean_proof: "@TopologyByExample.CoverGames.omega_of_kLindelof X _ h1"
---
## Statement

Every [$k$-Lindelöf](../properties/k-lindelof.md) space is
[$\omega$-Lindelöf](../properties/omega-lindelof.md).

## Proof

Fix an $\omega$-cover $\mathcal U$ and a positive integer $n$. For each
compact $K$, the sets $U^n$ with $U\in\mathcal U$ cover $K^n$, so finitely
many suffice. Their union contains $W^n$ for some open neighbourhood $W$
of $K$. Indeed, for compact $A,B$ an open neighbourhood of $A\times B$
contains a product of neighbourhoods. First use finitely many rectangles
along each $\{a\}\times B$, then finitely many of the resulting rectangles
over $A$. Iterate this argument and intersect the $n$ neighbourhoods.

If any such $W$ is the whole space, the corresponding finite choice handles
all sets of at most $n$ points. Otherwise these $W$ form a $k$-cover.
Take a countable $k$-subcover and keep the corresponding finite choices
from $\mathcal U$. Their union handles every nonempty set of at most $n$
points. Combine the choices for all $n$. $\blacksquare$
