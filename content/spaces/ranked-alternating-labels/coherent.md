---
value: true
status: lean
lean: TopologyByExample.RankAlternating.coherent
---
An ultrafilter on $E$ having a limit contains a positive test and
is therefore concentrated on finitely many levels. In the finer
[product topology](locally-compact.md) these levels form a compact
set. A limit $y$ there agrees at each position with the entry
selected by the ultrafilter. It is a limit for the positive tests
and extends every other such limit.

This greatest limit property passes to $X$. Lift an ultrafilter
on $X$ by any section. Given a limit downstairs, some point of
its finite fibre must be a limit of this lift. Otherwise choose
an open neighbourhood of each point of the fibre outside the
lifted ultrafilter. Their union contains the full preimage of
a neighbourhood downstairs, since the quotient map is closed
by finiteness of the group. This contradicts the ultrafilter
property. The projection of the greatest limit upstairs is
therefore a greatest limit downstairs.

An ultrafilter containing two compact saturated sets has a limit
in each. Its greatest limit belongs to both by saturation, giving
compactness of the intersection. $\blacksquare$
