---
name: A Hausdorff homotopy model for countably metacompact pseudonormal spaces with countable dispersion
kind: general
concerns:
  properties: [countably-metacompact, pseudonormal, has-countable-dispersion-set]
status: lean
lean: TopologyByExample.DimensionClosedCurves.dispersion_model
---
## Statement

Let $X$ be a [countably metacompact](../properties/countably-metacompact.md)
[pseudonormal](../properties/pseudonormal.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md).
Write $Q$ for its [Kolmogorov quotient](../operators/kolmogorov-quotient.md).
The subspace $Y$ of closed points of $Q$ is Hausdorff, has a countable
dispersion set and is homotopy equivalent to $X$.

## Proof

The quotient $Q$ is [countably metacompact](kolmogorov-quotient-countably-metacompact.md)
and has a [countable dispersion set](kolmogorov-quotient-has-countable-dispersion-set.md).
Intersecting that set with $Y$ gives a countable dispersion set in $Y$.
The quotient is also [pseudonormal](kolmogorov-quotient-pseudonormal.md)
since each fibre of the projection contains at most one point outside
a given countable dispersion set in $X$.

For each $z\in Q$ the closure of $\{z\}$ contains a
[closed class of indistinguishable points](dispersion-minimal-closed-classes.md).
Since $Q$ is $T_0$, this class is a singleton.
Let $r(z)$ be a closed point in $\overline{\{z\}}$. This choice fixes
every closed point. Given a closed point $p$ and an open neighbourhood
$U$ of $p$, separate $\{p\}$ from the complement of $U$ by disjoint open
sets. This gives an open neighbourhood $V$ of $p$ with
$\overline V\subseteq U$. In particular distinct closed points have
disjoint neighbourhoods. If $r(z)=p$ then $z\in V$, and every point of
$V$ maps into $\overline V$. Thus $r$ is continuous.

The inclusion of $Y$ is a homotopy inverse to $r$. Keep $z$ fixed
until time $1$, then move it to $r(z)$. This is continuous at the
last instant since $r^{-1}(U\cap Y)$ is open and contained in $U$ for
each open subset $U$ of $Q$.

Composing with the [homotopy equivalence](kolmogorov-quotient-homotopy-equivalence.md)
$X\to Q$ gives the required homotopy equivalence $X\to Y$. $\blacksquare$
