---
name: 'Winning strategies for finite responses give polarized partitions'
kind: general
concerns:
  properties: [omega-menger]
status: lean
lean: TopologyByExample.PolarizedCovers.strategic
---
## Statement

Suppose that when the first player offers an
[$\omega$-cover](../properties/omega-menger.md) in each inning, the
second player has a strategy for choosing finitely many members each
time so that all choices together form an $\omega$-cover. Then the
[polarized partition relation](polarized-omega-covers.md) holds.

## Proof

We obtain [eventual finite selections](polarized-omega-eventual.md).
Fix a winning strategy and a sequence $(\mathcal U_n)$ of
$\omega$-covers. From $\mathcal U_n$ take all responses the strategy
can give after at most $n$ earlier moves drawn from
$\mathcal U_0,\ldots,\mathcal U_n$. There are only finitely many such
histories and each response is finite.

If some finite set is missed at infinitely many indices, play the
covers at those indices in increasing order. Whenever $\mathcal U_n$
is played, the earlier covers are among the first $n$ and there were
at most $n$ of them. Thus the actual reply is one of the responses
already included at that index. No reply catches the given finite
set, contradicting the winning strategy. $\blacksquare$
