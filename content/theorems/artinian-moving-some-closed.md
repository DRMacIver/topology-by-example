---
name: Keeping a pair of marked closed points
kind: general
concerns:
  properties: [finite, t0, connected, has-closed-point, has-isolated-point,
    homeomorphism-fixed-point-property, abelian-homeomorphism-group]
status: lean
lean: TopologyByExample.UpperTails.some_sites
---
## Statement

Let $X$ be a disconnected [finite space with moving marks](moving-marked-indiscrete-fibres.md)
satisfying the commutativity and fixation conditions for doubletons.
Suppose every closed point is marked and every isolated point is
unmarked. There is a nonempty invariant selection of sites for
[upper tails](artinian-moving-upper-tails.md) leaving two marked
closed points with a common generisation unselected.

## Proof

Every point has an isolated generisation, by finiteness and T₀.
The given motion fixes all isolated points. A clopen set contains a
point exactly when it contains such a generisation of that point, so
every clopen set is invariant.

Take a common generisation of the two distinct closed points in the
hypotheses. By disconnectedness there is a nonempty clopen set missing
this generisation. It misses both closed points too. Select the closed
points in this set. There is at least one since every point has a
closed specialisation. $\blacksquare$
