---
name: The fundamental group
order: 5
status: lean
lean: TopologyByExample.TriangleGroups.Trifold.deckGroup
---
## Statement

At every base point the fundamental group of $E$ is isomorphic
to $T$, an infinite perfect group.

## Proof

The [universal covering](covering.md) identifies the fundamental
group with $T$. The projection $T\to\Pi$ has kernel the copy
of $K$ in the last factor and has section
$(a,b)\mapsto(a,b,b)$. The group $\Pi$ is
[perfect](../../reflected-power-bundle/results/base.md), so its
image under the section lies in the commutator subgroup of $T$.

The last projection $T\to D'$ is onto, since the second
projection of $\Pi$ is onto. This proves infinitude and shows
that commutators in $T$ with the last copy of $K$ generate
the copy of $[D',K]$ there. This is
[all of $K$](kernel.md), giving perfectness. $\blacksquare$
