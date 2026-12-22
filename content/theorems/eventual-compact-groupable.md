---
name: 'Groupable $\omega$-subcovers from eventual compact selections'
kind: general
concerns:
  properties: [k-menger, strategically-k-menger, omega-choose-groupable]
status: lean
lean: TopologyByExample.CoverGames.EventualCompactSelection.groupable
---
## Statement

Suppose that for each sequence of $k$-covers $\mathcal U_n$ we can
choose finite $\mathcal V_n\subseteq\mathcal U_n$ so that each
compact subset of $X$ lies in a single member of $\mathcal V_n$ for
every sufficiently large $n$. Then every open $\omega$-cover of $X$
has a [groupable $\omega$-subcover](../properties/omega-choose-groupable.md).

These eventual selections
[follow from a winning strategy](eventual-compact-selections.md)
for the second player in the $k$-Menger game and
imply the [$k$-Menger property](../properties/k-menger.md).

## Proof

We may allow the whole space in the input covers. At each such round
select it. To apply the hypothesis to the other rounds, fill the gaps
with any one of the remaining covers, unless all rounds are already
settled.

First let $(\mathcal A_n)$ be a sequence of open $\omega$-covers.
For each $n$ take all open sets $W$ for which some finite part
$\mathcal F_{n,W}$ of $\mathcal A_n$ catches every subset of $W$
of size at most $n$, meaning that some member contains the subset.
By the [finite selection argument near compact sets](k-menger-implies-omega-menger.md)
every compact set lies in such a $W$. Make eventual compact selections
from these families and let $\mathcal B_n$ be the union of the finitely
many corresponding $\mathcal F_{n,W}$. Each finite set $s$ is caught by
$\mathcal B_n$ for all sufficiently large $n$, since $s$ is compact and
eventually $n\ge |s|$.

Now take one open $\omega$-cover. It has a countable $\omega$-subcover
by [$k$-Lindelöfness](k-menger-implies-k-lindelof.md) and its
[consequence for $\omega$-covers](k-lindelof-implies-omega-lindelof.md).
List the subcover as $(U_i)$. Delete $U_0,\ldots,U_{n-1}$ to obtain
$\mathcal A_n$. This is still an $\omega$-cover, since we can enlarge
any finite set by a point outside each deleted member before covering it.

Apply the preceding selection argument to $(\mathcal A_n)$. The blocks
$\mathcal B_n$ are eventually nonempty by considering the empty set.
Each member of a fixed block is excluded from all sufficiently late
blocks. Recursively keep an infinite subsequence of pairwise disjoint
nonempty blocks. Each finite set is still caught eventually, giving
the desired grouping. $\blacksquare$
