---
name: A dense countable intersection of open sets in a Baire space is Baire
kind: general
status: lean
lean: IsGδ.baireSpace_of_dense
concerns:
  properties: [baire]
---
## Statement

Let $X$ be Baire, and let $D$ be a dense subset that is a countable
intersection of open subsets of $X$. Then $D$ is Baire in its subspace topology.

## Proof

Write $D=\bigcap_n G_n$ with each $G_n$ open in $X$. Since each $G_n$
contains the dense set $D$, it is dense. Let $V_n$ be dense open subsets of
$D$, and choose open sets $U_n\subseteq X$ with $V_n=D\cap U_n$.
Each $U_n$ is dense in $X$: every nonempty open set meets $D$ in a nonempty
relatively open set, which meets $V_n$.

The Baire property makes $H=\bigcap_n(G_n\cap U_n)$ dense in $X$.
This set lies in $D$ and equals $\bigcap_n V_n$. Any nonempty relatively
open subset $D\cap W$ has $W$ open and nonempty in $X$, so $W$ meets $H$.
Therefore $H$ is dense in $D$. $\blacksquare$
