---
name: Countable products of Lindelöf Σ-spaces
kind: general
concerns: {properties: [lindelof-sigma]}
status: lean
lean: TopologyByExample.LindelofSigma.pi
---
## Statement

A countable product of [Lindelöf Σ-spaces](../properties/lindelof-sigma.md) is a Lindelöf Σ-space.

## Proof

In the product $\prod_i X_i$ use all products $\prod_i K_i$
from the given compact covers. These are compact by Tychonoff's theorem.
Take the finite intersections of cylinders obtained from the countable
families in the individual spaces. There are only countably many of them.

Suppose $\prod_i K_i$ lies in an open set $U$. There are open
neighbourhoods $V_i$ of $K_i$, with only finitely many $V_i\ne X_i$,
such that $\prod_i V_i\subseteq U$. Otherwise these products, together
with the complement of $U$, have the finite intersection property.
An ultrafilter containing all these sets projects in each coordinate
to an ultrafilter containing every neighbourhood of $K_i$, and so has
a limit there in $K_i$. Indeed, if no point of $K_i$ is a limit,
finitely many neighbourhoods outside that ultrafilter cover $K_i$,
a contradiction. The original ultrafilter then converges to a point
of $\prod_i K_i$, contrary to its containing the complement of $U$.

Refining each of the finitely many restrictions $V_i$ by a member of
the corresponding family gives the required finite intersection of
cylinders between $\prod_i K_i$ and $U$. $\blacksquare$
