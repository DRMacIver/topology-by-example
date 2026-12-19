---
name: Pseudonormal Lindelöf spaces with a countable dispersion set are normal
kind: implication
hypotheses: [has-countable-dispersion-set, pseudonormal, lindelof]
conclusion: normal
status: lean
lean: TopologyByExample.DispersionSmallTests.normal
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md)
[Lindelöf](../properties/lindelof.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
is [normal](../properties/normal.md).

## Proof

Let $A,B$ be disjoint closed sets. We may assume both are nonempty.
Every point closure contains a
[nonempty countable closed set](dispersion-countable-point-closure.md).
By [pseudonormal separation](minimal-closed-set-separation.md), each point
of $A$ has an open neighbourhood whose closure misses $B$.

Since $A$ is closed in a Lindelöf space, we can cover it by a sequence
$(U_n)$ of such neighbourhoods, repeating terms if needed.
Likewise cover $B$ by open sets $V_n$ whose closures miss $A$.
Put
$$
U=\bigcup_n\left(U_n\setminus\bigcup_{i\le n}\overline{V_i}\right),
\qquad
V=\bigcup_n\left(V_n\setminus\bigcup_{i\le n}\overline{U_i}\right).
$$
Each term is open because we removed only finitely many closed sets.
No point of $A$ was removed from any $U_n$, and no point of $B$
from any $V_n$. The $n$th term of $U$ misses the $m$th term of $V$
when $m\le n$ by the first subtraction, and when $n\le m$ by the
second. Thus $U,V$ are disjoint open neighbourhoods of $A,B$.
$\blacksquare$
