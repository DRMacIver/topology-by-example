---
name: A space that is not a $d$-space and has a dispersion point is ω-Menger
kind: implication
hypotheses:
- ~d-space
- ~dispersion-free
conclusion: omega-menger
status: lean
lean: TopologyByExample.ForbiddenTriples.T228
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T228 _ _ h1 h2 hn)
---
## Statement

If a space $X$ [is not a $d$-space](../properties/d-space.md) and [has a dispersion point](../properties/dispersion-free.md), then $X$ [is ω-Menger](../properties/omega-menger.md).

## Proof

$X$ [has a dispersion point](not-has-dispersion-point-implies-dispersion-free.md), [is biconnected](dispersion-point-implies-biconnected.md), and [is well-filtered](has-dispersion-point-implies-well-filtered.md). It follows that $X$ [is not T₀](well-filtered-t0-implies-d-space.md), [is finite](biconnected-not-t0-implies-finite.md), and [is countable](finite-implies-countable.md).

It follows that $X$ [is ω-Rothberger](countable-implies-omega-rothberger.md). Thus $X$ [is ω-Menger](omega-rothberger-implies-omega-menger.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not a $d$-space and has a dispersion point.
* [The doubled discrete real line](../spaces/doubled-discrete-reals/index.md) is not a $d$-space and is not ω-Menger.
* [The Erdős star over the discrete power set of the reals](../spaces/power-set-erdos-star/index.md) has a dispersion point and is not ω-Menger.
