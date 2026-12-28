---
name: The strong Choquet game in weakly compact-bounded submaximal spaces
kind: implication
hypotheses: [submaximal, weakly-compact-bounded]
conclusion: strongly-choquet
status: lean
lean: TopologyByExample.SubmaximalSpace.stronglyChoquet_of_weaklyCompactBounded
---
## Statement

Every [weakly compact-bounded](../properties/weakly-compact-bounded.md)
[submaximal](../properties/submaximal.md) space is
[strongly Choquet](../properties/strongly-choquet.md).

## Proof

Let $E$ be the closed set of nonisolated points and let $F$ be its
boundary. This nowhere dense set is
[discrete](nodec-iff-nowhere-dense-discrete.md), since submaximal
spaces are [nodec](submaximal-implies-nodec.md).

The second player responds to a marked point $x$ in an open set $U$
as follows.

* At an isolated point play $\{x\}$.
* At a point of $\operatorname{int}E$ play $U\cap\operatorname{int}E$.
* At a point of $F$ play an open neighbourhood inside $U$ meeting
  $F$ only at $x$.

If every marked point is in $F$, the first response forces all the
marked points to coincide. Otherwise one response meets each
compact set in only finitely many points, since
[compact sets contain only finitely many nonisolated points](submaximal-compact-nonisolated.md).

By weak compact-boundedness some compact set meets infinitely many
of the first player's moves. From the specified response onwards
all these meetings lie in a finite set, so one point belongs to
infinitely many moves. Since the moves are nested, this point belongs
to all of them. $\blacksquare$
