---
name: First-point retractions have connected fibres
kind: general
status: lean
lean: TopologyByExample.DendriteTheory.hasConnectedFibers_gateMap
references:
- source: nadler-continuum-theory
  locator: 10.24–10.26, pp. 175–176
---
## Statement

Under the hypotheses and notation of
[first-point retractions](dendrite-first-point-map-continuous.md),
every fibre of $r_K$ is connected.

## Proof

If $r_K(x)=p$, every point of $[x,p]$ also has first point $p$: its
terminal subarc meets $K$ only at $p$. For $x,y\in r_K^{-1}(\{p\})$,
the connected set $[x,p]\cup[p,y]$ lies in the fibre and contains both
points. A set in which every pair lies in a connected subset is connected.
Empty fibres are connected as well. $\blacksquare$
