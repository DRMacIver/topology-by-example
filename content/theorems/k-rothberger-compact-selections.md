---
name: Rothberger selections from selections covering each compact set
kind: general
concerns:
  properties: [compact, k-rothberger, rothberger]
status: lean
lean: TopologyByExample.CoverGames.rothberger_of_kRothberger_compact_selections
---
## Statement

Let $X$ be [$k$-Rothberger](../properties/k-rothberger.md).
Assume that for each compact $K\subseteq X$ and each sequence of
nonempty open covers of $X$ one can choose a member of each so that
the chosen sets cover $K$. Then $X$ is [Rothberger](../properties/rothberger.md).

## Proof

Given a sequence of nonempty open covers, partition its indices into
infinitely many infinite sets $B_n$. Let $\mathcal V_n$ consist of
all unions obtained by making one choice at every index in $B_n$.
Each compact subset of $X$ lies in a single member of $\mathcal V_n$
by hypothesis.

If some $\mathcal V_n$ contains $X$, take choices witnessing this
and choose arbitrarily at the other indices. Otherwise the
$\mathcal V_n$ are $k$-covers. Choose one member of each so that the
chosen members form a $k$-cover. The choices on the disjoint sets
$B_n$ giving those unions together cover $X$, since each singleton
is compact. $\blacksquare$
