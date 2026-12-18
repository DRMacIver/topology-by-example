---
name: A single-point indiscrete blow-up has a countable dispersion set iff the space is
kind: transfer
operator: single-point-blowup
rule: iff-all
property: has-countable-dispersion-set
status: lean
lean: TopologyByExample.SinglePointBlowUp.hasCountableDispersionSet_iff
---
## Statement

The [single-point indiscrete blow-up](../operators/single-point-blowup.md) $\operatorname{BlowUp}_1(X)$ [has a countable dispersion set](../properties/has-countable-dispersion-set.md) if and only if $X$ does.

## Proof

Intersecting with the embedded copy of $X$ carries a countable dispersion set back to $X$; conversely, adjoining the single duplicate point to a countable dispersion set of $X$ leaves a complement homeomorphic to the complement in $X$. $\blacksquare$
