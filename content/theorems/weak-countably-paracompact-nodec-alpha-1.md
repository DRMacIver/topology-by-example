---
name: '$\alpha_1$ from weak first countability in countably paracompact nodec spaces'
kind: implication
hypotheses: [countably-paracompact, weakly-first-countable, nodec]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.one_of_weak_nodec
---
## Statement

Every [countably paracompact](../properties/countably-paracompact.md)
[weakly first countable](../properties/weakly-first-countable.md)
[nodec](../properties/nodec.md) space has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Fix $x$ and let $C$ be the set of points that cannot be separated
from $x$ by disjoint neighbourhoods. We know that
[$C$ converges to $x$](nodec-neighbourhood-cluster-points-converge.md).
Choose decreasing weak bases $B_n(y)$ and write $W_n(y)$ for the
intersection of all open sets containing $B_n(y)$.

We claim that whenever $S$ converges to $x$, the set
$T=S\setminus(C\cup W_n(x))$ is finite. Suppose it were infinite.
Any limit $y$ of an infinite subset of $T$ lies in $C$, as the
subset also converges to $x$. It lies outside the interior of $C$
since $T$ misses $C$. Thus $y$ lies in the boundary of $C$. The set
$C$ is closed, so its boundary is nowhere dense. By the nodec property
we can remove every point of this boundary other than $x$, leaving
an open neighbourhood of $x$.

The [saturated weak base argument](weak-base-saturated-limits.md)
now gives a contradiction. Indeed, $T$ misses the intersection of
all neighbourhoods of $x$, and within the chosen open neighbourhood
no infinite subset of $T$ has any limit other than $x$. Hence $T$
must meet $W_n(x)$.

For countably infinite $S_n$ converging to $x$, put
$$A=\bigcup_n\bigl(S_n\cap(C\cup W_n(x))\bigr).$$
By the claim this countably infinite set contains almost all of each
$S_n$. Every neighbourhood of $x$ misses finitely many points of $C$
and contains all sufficiently late $W_n(x)$. Only the finitely many
earlier rows can contribute further missed points, finitely many each.
Thus $A$ converges to $x$. $\blacksquare$
