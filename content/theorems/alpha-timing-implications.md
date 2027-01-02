---
name: 'Exact implications between ideal timing rules'
kind: general
concerns:
  properties: [alpha-2, alpha-3, alpha-4]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Timing.implies_iff
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Use the [static choice principles and Katětov order](alpha-timing-katetov.md).
For proper ideals $I$ and $(J_b)_{b\subseteq\mathbb N}$ containing
the finite sets, the following are equivalent.

1. At any point $x$ of any space, if all $S_{J_b^+}(x)$ hold then
   $S_{I^+}(x)$ holds.
2. Some $b$ has $I\le_K J_b$.

## Proof

*Reduction implies implication.* If $I\le_K J_b$, the
[reindexing argument](alpha-timing-katetov.md)
gives the implication without any set-theoretic hypothesis.

*Without a reduction.* Take the [projection model](alpha-timing-projection.md).
All the premises hold at every point, and the hit ideal on its
standard array is $I$. Thus there is no converging set hitting
the standard array on an $I$-positive set. The conclusion fails at
the corner. $\blacksquare$

## Variants

This criterion applies to every nonempty family of at most continuum
many premises by allowing repetitions. In particular,
$S_{J^+}(x)$ implies $S_{I^+}(x)$ at every point of every space
exactly when $I\le_K J$. The same criterion works with all the
principles required globally. Indeed, each positive implication
applies pointwise, and each counterexample above satisfies all its
premises globally. $\blacksquare$

## Tall ideals

An ideal is *tall* if it contains an infinite subset of every infinite
set. A timing ideal $I$ is tall exactly when $I\not\le_K\mathrm{Fin}$.
For tall $I$, the argument [for the Fubini square](alpha-timing-fubini-order.md)
gives an infinite preimage for every proposed reduction. If $I$ fails
to be tall, enumerate without repetitions an infinite set meeting each
member of $I$ finitely. The enumeration witnesses $I\le_K\mathrm{Fin}$.

Taking all $J_b=\mathrm{Fin}$ in the projection model, every tall
timing ideal occurs as all three row ideals of a single disjoint
array in an [$\alpha_4$](../properties/alpha-4.md) space.
Conversely, the hit ideal of any such array in an $\alpha_4$ space
is tall, by applying $\alpha_4$ to each infinite subarray.
$\blacksquare$

For timing rules with a final finite-set factor there is also
[a result for arbitrary conjunctions](alpha-timing-spectra.md).
