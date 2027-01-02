---
name: 'One array witnesses failure of full transversal dichotomy through every deletion of finite supports'
kind: general
concerns:
  properties: [full-transversal-dichotomy]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.Alpha.Branch.not_fullAt_between
---
## Statement

Let $X$ be an [$\aleph_1$-generalised tower](alpha-interval-lower.md)
and $Y$ the characteristic functions of the ranges of the increasing
enumerations in $X$. Let $\mathrm{Fin}$ denote the finite supports
in [Cantor space](../spaces/cantor-set/index.md). For every
$$
 Y\subseteq T\subseteq Y\cup\mathrm{Fin}
$$
the [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
fails at infinity in the [one-point compactification](../operators/one-point-compactification.md)
of the [Ψ-space of the branches](../families/psi-spaces/index.md)
of $T$. The same array of finite words witnesses every failure.
After any thinning a single choice of transversal works for all these
label sets.

## Proof

Let $R_n$ consist of the words ending in their $(n+1)$st one.
For the labels in $Y$ the [array argument](alpha-interval-rows.md)
applies by [unboundedness](alpha-interval-unbounded.md) and
[eventual difference](alpha-interval-choices.md). Thus the rows
converge to infinity. No set converging to infinity contains a tail
of infinitely many rows, and after any thinning one can choose a
full transversal converging to infinity.

The branch of each finite support meets the **whole union** of the
rows finitely, since the last position of any prefix in the union
belongs to the support. As [convergence at infinity](compact-psi-convergence.md)
amounts to meeting each labelled branch finitely, adding any family
of these branches preserves convergence of each row and of the
chosen transversal. Conversely a converging set containing a tail of
infinitely many rows would give the same capture on $Y$ by restricting
to the array, which is impossible. $\blacksquare$
