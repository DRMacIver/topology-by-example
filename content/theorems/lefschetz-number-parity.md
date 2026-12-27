---
name: Parity of the Lefschetz number when each Betti number is at most one
kind: general
concerns:
  properties: [finitely-generated-homology, euler-characteristic-zero, homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.CWComplexes.lefschetz_number_mod_two
---
## Statement

Suppose $X$ has [finitely generated total homology](../properties/finitely-generated-homology.md),
its rational Euler characteristic is defined, and each rational Betti
number is at most one. For any continuous self-map $f$ admitting
a homotopy left inverse, the rational Lefschetz number
$$
L(f)=\sum_{n\geq 0}(-1)^n\operatorname{tr}
  \bigl(f_*\colon H_n(X;\mathbb Q)\to H_n(X;\mathbb Q)\bigr)
$$
differs from $\chi(X)$ by an even integer.

## Proof

In a positive degree with Betti number one, the
[induced map acts by a sign](rank-one-homology-sign.md).
If the zeroth Betti number is one, $X$ has just one path component
and the induced map in degree zero fixes its generator.
In every degree of rank zero the trace vanishes.

Thus each trace differs from the corresponding Betti number by
either $0$ or $-2$. Taking the alternating sum of these differences
gives an even integer. $\blacksquare$
