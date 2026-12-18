---
name: Two values that force a continuous self-map to be constant
order: 2
status: lean
lean: TopologyByExample.MixedLimits.forced
---
## Statement

For every point $e$ there is a kind of limit such that any continuous
self-map taking $e$ to either limit of that kind is constant.

## Proof

Each isolated point specialises to $p$. None of the four limits is comparable
under specialisation with any other point, since it is closed and
its neighbourhoods can exclude any other given point. Hence a
continuous self-map $f$ taking $p$ or any isolated point to a limit
must take all isolated points to that limit. By density it is constant.

Suppose $f(a_i)=b_j$. There is a neighbourhood of $b_j$ meeting
$f[N]$ only possibly at $b_j$ itself, obtained by omitting the countable
set $f[N]\cap R$ from $R$ and adjoining $b_j$. Its preimage contains
all but finitely many points of $N$, so some isolated point maps to
$b_j$.

Suppose instead that $f(b_i)=a_j$. Intersect the neighbourhoods of
$a_j$ obtained by adjoining $a_j$ to $N$ with one point deleted.
Their intersection is $\{a_j\}$. Each preimage contains all but
countably many points of $R$, so the countable intersection of the
preimages still meets $R$. Again some isolated point maps to the
target limit.

Thus for a limit $e$ choose the opposite kind, and for any other $e$
either kind suffices. $\blacksquare$
