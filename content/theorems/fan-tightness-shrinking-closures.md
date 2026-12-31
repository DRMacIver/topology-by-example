---
name: 'Closures of sets shrinking to a point'
kind: general
concerns:
  properties: [countable-fan-tightness, weak-hausdorff, unique-sequential-limits]
status: lean
lean: TopologyByExample.FanTightness.ClosedSequences.mem_closures
---
## Statement

Let $X$ have [countable fan tightness](../properties/countable-fan-tightness.md)
and suppose each converging sequence with its limit is closed.
If every neighbourhood of $x$ contains $D_n$ for all sufficiently
large $n$, then
$$
\bigcap_n \overline{D_n}\subseteq\{x\}.
$$
The sets $D_n$ need not be neighbourhoods.

## Proof

Suppose $y\ne x$ belongs to all the closures. Singletons are closed
by considering constant sequences. Discard an initial segment so
that no $D_n$ contains $y$.

Choose finite $F_n\subseteq D_n$ with
$y\in\overline{\bigcup_n F_n}$. The union is infinite, since a finite
set is closed and the union omits $y$. Enumerate it without repetition.
The enumeration converges to $x$, since outside any neighbourhood only
finitely many finite sets contribute. Its range with $x$ adjoined is
closed and omits $y$, a contradiction. $\blacksquare$
