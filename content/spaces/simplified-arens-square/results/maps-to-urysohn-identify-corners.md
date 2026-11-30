---
name: Continuous maps to Urysohn spaces identify the corners
status: lean
lean: TopologyByExample.SimplifiedArensSquare.eq_of_continuous
order: 2
---
## Statement

If $Y$ is a [Urysohn](../../../properties/urysohn.md) space and $f : X \to Y$ is continuous, then
$f(L) = f(R)$.

## Proof

Suppose $f(L) \ne f(R)$. Since $Y$ is Urysohn, there are neighbourhoods $A$ of $f(L)$ and $B$ of
$f(R)$ with disjoint closures. Then $f^{-1}(A)$ and $f^{-1}(B)$ are neighbourhoods of $L$ and $R$,
so [their closures meet](corner-closures-meet.md) at some point $z$. By continuity,
$f(\overline{f^{-1}(A)}) \subseteq \overline{A}$ and likewise for $B$, so $f(z)$ lies in
$\overline{A} \cap \overline{B} = \emptyset$, a contradiction. $\blacksquare$
