---
name: Rational Betti numbers and the rank of integral homology
kind: general
concerns:
  properties: [finitely-generated-homology, rationally-acyclic]
status: lean
lean: TopologyByExample.CWComplexes.finrank_rational_eq_integral
---
## Statement

For every space $X$ and $n\geq 1$,
$$
\dim_{\mathbb Q}H_n(X;\mathbb Q)
=\operatorname{rank}_{\mathbb Z}H_n(X;\mathbb Z),
$$
where both sides are taken as natural numbers, assigning zero to
infinite ranks.

## Proof

A rational singular chain can be multiplied by a positive integer
to give an integral chain, since it has finite support. If the
chain is a cycle, so is the integral chain, because each integral
chain group injects into the corresponding rational one. If an
integral cycle bounds a rational chain, clearing denominators in
that chain exhibits a positive multiple of the cycle as an integral
boundary.

Consequently $H_n(X;\mathbb Q)$ is the localization of
$H_n(X;\mathbb Z)$ at the positive integers. Localization preserves
rank, and the rank of a rational vector space as an abelian group
is its dimension over $\mathbb Q$. $\blacksquare$
