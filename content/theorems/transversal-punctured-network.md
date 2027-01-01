---
name: 'Testing for a countable $cs^*$-network off the limit point'
kind: general
concerns:
  properties: [frechet-urysohn, t1, countable-k-network]
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.single_avoiding_iff_network
---
## Statement

Let $X$ be a [Fréchet–Urysohn](../properties/frechet-urysohn.md)
[T₁](../properties/t1.md) space, $x\in X$ and $D$ a countable
subset of $X\setminus\{x\}$. Let $\mathcal J_{x,D}$ be the ideal
of subsets of $D$ disjoint from some neighbourhood of $x$.

The ideal $\mathcal J_{x,D}$ is
[countably separated](transversal-single-ideal.md) if and only if
there is a countable [$cs^*$-network at $x$ on $D$](transversal-network-full.md).

## Proof

*The two orthogonals.* Write $\mathcal C_{x,D}$ for the sets
$A\subseteq D$ converging to $x$, so every neighbourhood of $x$
contains all but finitely many points of $A$. Then
$$
 \mathcal C_{x,D}=\mathcal J_{x,D}^{\perp}.
$$
This follows by [testing against complements of neighbourhoods](transversal-separated-pair.md).

We also have $\mathcal J_{x,D}=\mathcal C_{x,D}^{\perp}$.
The forward inclusion follows from the first identity. If
$B\subseteq D$ meets every neighbourhood of $x$, then $x\in\overline B$.
By the Fréchet–Urysohn property, some sequence in $B$ tends to $x$.
Its range is infinite, since a finite range would be closed by T₁
and would omit $x$. The range belongs to $\mathcal C_{x,D}$ and
is contained in $B$, so $B\notin\mathcal C_{x,D}^{\perp}$.

*From the ideal to a network.* The identities give bipolarity of
$\mathcal J_{x,D}$. If this ideal is countably separated, the
[single-ideal criterion](transversal-single-ideal.md) separates it
from $\mathcal C_{x,D}$. Complement the separators in $D$ to
exchange the families. The [network criterion for a pair](transversal-separated-pair.md)
now gives the required network.

*From a network to the ideal.* The network gives
[separators for $\mathcal C_{x,D}$ and $\mathcal J_{x,D}$](transversal-separated-pair.md).
Complementing the separators gives separation of $\mathcal J_{x,D}$
from its orthogonal, which implies
[countable separation of the ideal](transversal-single-ideal.md).
$\blacksquare$

Since the two ideals are mutual orthogonals, the
[same test on the converging sets](transversal-single-ideal.md)
is equivalent to the one on $\mathcal J_{x,D}$. $\blacksquare$
