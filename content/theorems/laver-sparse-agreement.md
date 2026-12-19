---
name: Sparse agreement in the Laver model
kind: general
status: lean
lean: TopologyByExample.Forcing.sparseAgreementIn_laver
references:
  - {source: laver-1976-consistency-borel-conjecture, locator: 'pp. 159–168', note: 'localization and the argument with a fresh Laver real'}
---
## Statement

In the countable support iteration of Laver forcing of length $\omega_2$
over a countable transitive model of [CH](../axioms/ch.md),
the [sparse agreement principle](sparse-agreement-borel-conjecture.md)
holds in the final extension.

## Proof

Fix the family $X$ of at most $\aleph_1$ functions. The iteration is
proper and has the $\aleph_2$-chain condition. Code an enumeration of
a nonempty $X$ by a subset of $\omega_1\times\omega\times\omega$.
For each possible entry take a maximal antichain deciding membership.
Together these antichains use at most $\aleph_1$ coordinates, since
each condition has countable support. Thus $X$ itself belongs to some
intermediate model. The empty family needs no argument.

Let $f$ be the next Laver real. Fix any $g\in\omega^\omega$ in the
final extension. By [localization](laver-localization.md) there is
a sequence of finite sets $A_n$ in the extension immediately after
adding $f$, with
$$
 A_n\subseteq\{0,\ldots,f(n)\},\qquad
 g(n)\le f(n)\ \Longrightarrow\ g(n)\in A_n.
$$
A function in the original ground model bounds their sizes.

By [avoidance in one step](laver-list-avoidance.md), only countably
many $x\in X$ satisfy $x(f(n))\in A_n$ infinitely often. Since
$x(i)\le i$, any equality $x(f(n))=g(n)$ implies $x(f(n))\in A_n$.
The same countable exceptional set therefore works for $g$.
$\blacksquare$
