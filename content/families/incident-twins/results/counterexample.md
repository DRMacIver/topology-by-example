---
name: 'Weak continuous Urysohn separation need not give uniform separators'
order: 11
status: lean
lean: TopologyByExample.IncidentTwins.counterexample
references:
  - source: hart-van-mill-simon-2014-recent-progress-iii
    locator: 'Gruenhage, Generalized metrizable spaces, Question 4.3, author copy p. 7'
    note: 'The counterexample answers the question asked there.'
---
## Statement

The [complete incidence space on the full reserve](../../../spaces/incident-twin-complete-large/index.md)
is weakly continuously Urysohn and fails to be continuously Urysohn.

## Proof

The [joint separator](weak.md) works on this space.
Its old subspace is [selective with continuum many anchor pairs](../../../spaces/isolated-twins-before-continuum/index.md),
so the [complete graph test](full.md) precludes a continuous
choice of separators in the uniform norm. $\blacksquare$
