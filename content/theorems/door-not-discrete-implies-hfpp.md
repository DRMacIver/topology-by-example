---
name: Nondiscrete door spaces have the homeomorphism fixed-point property
kind: implication
hypotheses: [door, ~discrete]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.DoorSpace.hfpp_of_not_discrete
---
## Statement

Every nondiscrete [door space](../properties/door.md) has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

If there is just one nonisolated point then
[every homeomorphism fixes it](almost-discrete-implies-hfpp.md).
Otherwise, by the [description of door spaces](door-ultrafilter-presentation.md),
there is an [ultrafilter](../glossary/filter-and-ultrafilter.md)
$\mathcal U$ such that the open sets are its members and the sets
consisting entirely of isolated points.

Let $h$ be a homeomorphism of the space onto itself and choose a nonisolated
point $p$. If $U\in\mathcal U$, then $U\cup\{h(p)\}$ is open. Its preimage
$h^{-1}(U)\cup\{p\}$ is open and contains $p$, so belongs to $\mathcal U$.
Since $\{p\}$ is not open, its complement belongs to $\mathcal U$.
Intersecting with this complement gives a member of $\mathcal U$ contained
in $h^{-1}(U)$. Thus $h^{-1}(U)\in\mathcal U$. Applying the same argument
to $h^{-1}$ gives $h(U)\in\mathcal U$.

Choose $A$ disjoint from $h(A)$ such that
[all the points moved by $h$](maximal-displacement.md) lie in
$A\cup h(A)\cup h^{-1}(A)$. If $A$ belonged to $\mathcal U$, then so
would $h(A)$, contrary to disjointness. Hence $A^c\in\mathcal U$.
The set $A^c\cap h(A^c)\cap h^{-1}(A^c)$ belongs to $\mathcal U$,
so is nonempty, and $h$ fixes every point in it. $\blacksquare$
