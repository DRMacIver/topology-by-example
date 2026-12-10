---
name: A disjoint sum has open orbits if and only if both summands do
kind: transfer
operator: sum
rule: iff-all
property: open-orbits
status: lean
lean: TopologyByExample.OpenProblemTheorems.openOrbitsSpace_sum_iff
---
## Statement

A disjoint sum $X \sqcup Y$ has [open homeomorphism orbits](../properties/open-orbits.md) if and only if both $X$ and $Y$ have open homeomorphism orbits.

## Proof

If $X$ and $Y$ have open orbits, then each orbit in $X \sqcup Y$ is a union of images of orbits in $X$ and $Y$, and each summand embeds openly with autohomeomorphisms extending by the identity on the other summand.

Conversely, suppose $Z$ has open orbits and $C \subseteq Z$ is clopen. Each orbit of $Z$ is clopen, so for $x \in C$ the intersection $D = C \cap \operatorname{orb}_Z(x)$ is clopen in $Z$. Given $y \in D$ and an ambient autohomeomorphism $h$ with $h(x) = y$: if some clopen set $S \subseteq Z$ separates $x$ from a point $z \in D$, then exchanging disjoint clopen pieces of $C$ via $h$ (directly if $y \notin S$, or composed through $z$ if $y \in S$) yields an autohomeomorphism of $C$ taking $x$ to $y$; otherwise every clopen set containing $x$ contains $D$, so $h(D) = D$, and using $h$ on $D$ and the identity on $C \setminus D$ gives an autohomeomorphism of $C$ taking $x$ to $y$. Thus every orbit of $C$ is open in $C$. Applying this to the clopen summands $X$ and $Y$ of $X \sqcup Y$ shows that both have open orbits. $\blacksquare$
