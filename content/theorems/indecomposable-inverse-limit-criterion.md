---
name: An indecomposability criterion for inverse limits
kind: general
status: lean
lean: TopologyByExample.SequentialInverseLimit.indecomposableSpace
references:
- source: nadler-continuum-theory
  locator: 2.7, p. 21
---
## Statement

Let $L$ be an inverse limit of nonempty Hausdorff spaces $X_n$ under
continuous surjections $f_n:X_{n+1}\to X_n$. Suppose that whenever two
compact connected subsets $A,B$ cover $X_{n+1}$, either $f_n(A)=X_n$ or
$f_n(B)=X_n$. Then $L$ cannot be covered by two proper compact connected
subsets.

## Proof

Suppose compact connected subsets $A,B\subseteq L$ cover $L$. The
[coordinate projections are onto](sequential-inverse-limit-projections.md),
so $\pi_{n+1}(A)$ and $\pi_{n+1}(B)$ cover $X_{n+1}$. The hypothesis and
the bonding equations give $\pi_n(A)=X_n$ or $\pi_n(B)=X_n$ for every $n$.

If $\pi_m(A)=X_m$ for arbitrarily large $m$, every point of $L$ belongs
to every coordinate image of $A$: lift its $m$th coordinate into $A$ and
apply the bonding maps to reach any earlier coordinate. The
[compact-subset criterion](compact-subsets-inverse-limit-projections.md)
then gives $A=L$. Otherwise $\pi_m(B)=X_m$ for all sufficiently large
$m$, and the same argument gives $B=L$. $\blacksquare$
