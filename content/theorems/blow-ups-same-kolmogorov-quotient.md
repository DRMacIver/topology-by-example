---
name: Indiscrete products and single-point blow-ups keep the Kolmogorov quotient
kind: general
concerns:
  operators: [kolmogorov-quotient, indiscrete-double, indiscrete-countable-prod, indiscrete-continuum-prod, indiscrete-power-prod, indiscrete-super-prod, single-point-blowup, single-point-countable-blowup, single-point-continuum-blowup, single-point-power-blowup, single-point-super-blowup]
status: lean
lean: TopologyByExample.blowUps_separationQuotient
---
## Statement

Let $Y$ be obtained from a space $X$ in one of the following ways.

* $Y$ is the product of $X$ with an indiscrete space of cardinality
  $2$, $\aleph_0$, $\mathfrak c$, $2^{\mathfrak c}$ or $2^{2^{\mathfrak c}}$.
* $Y$ is the [single-point blow-up](../operators/single-point-blowup.md) of $X$,
  or its version adjoining an indiscrete set of duplicates of cardinality
  $\aleph_0$, $\mathfrak c$, $2^{\mathfrak c}$ or $2^{2^{\mathfrak c}}$.

Then the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $Y$ is
homeomorphic to the Kolmogorov quotient of $X$.

## Proof

In each case there is a continuous surjection $r:Y\to X$ that induces the
topology of $Y$, given by the projection or by the map that sends each
duplicate to the original point. If $X$ is empty, so is $Y$. The open sets of $Y$ are
the sets $r^{-1}(U)$ with $U$ open in $X$, so two points of $Y$ are
topologically indistinguishable exactly when their images are. Hence $r$ induces a
continuous bijection between the quotients. Its inverse is continuous, because an
open set of the quotient of $Y$ comes from some $r^{-1}(U)$ and
therefore corresponds to the image of $U$ in the quotient of $X$. $\blacksquare$
