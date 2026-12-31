---
name: Diamond gives functionally countable weak P-spaces whose finite powers are Lindelöf exactly below a given exponent
kind: general
axioms: [diamond]
concerns: {properties: [countable-sets-closed, functionally-countable, hereditarily-lindelof, tychonoff-space, lindelof-square, omega-lindelof, rothberger]}
status: lean
lean: TopologyByExample.ProjectivePowers.examples
---
## Statement

Assume [diamond](../axioms/diamond.md). For each finite $r\ge2$
there is a [Tychonoff](../properties/tychonoff-space.md),
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md),
[functionally countable](../properties/functionally-countable.md) space $X$
in which [every countable set is closed](../properties/countable-sets-closed.md),
that is, a weak P-space, such that
$$
X^m\text{ is Lindelöf}\quad\Longleftrightarrow\quad m<r
$$
for finite $m$. Moreover, for every subspace $S\subseteq X$
and every $m<r$, the space $S^m$ is [Lindelöf](../properties/lindelof.md),
functionally countable and [Rothberger](../properties/rothberger.md).

## Proof

Use the [sum of binary projections](diamond-souslin-omitted-word.md)
with $r$ summands. Each is homeomorphic to a subspace of a binary cube,
hence Tychonoff, and has
[all countable subsets closed](souslin-colours-realization.md).
Since the colour space is a singleton,
[all continuous real images are countable](souslin-colours-countable-images.md).
These properties and [hereditary Lindelöfness](souslin-colours-hereditarily-lindelof.md)
pass to the finite topological sum.

The [lower powers](souslin-omitted-word-lower-powers.md)
of every subspace are Lindelöf. They are also functionally
countable by [the finite product theorem](functionally-countable-finite-products-lindelof-subspaces.md).
Consequently they are
[projectively γ](functionally-countable-implies-projectively-gamma.md)
and hence [projectively Rothberger](projectively-gamma-implies-projectively-rothberger.md).
Since they are completely regular and Lindelöf, this yields
[the Rothberger property](projectively-rothberger-completely-regular-lindelof-implies-rothberger.md).

At $m=r$ the [omitted word gives an open cover with no countable
subcover](souslin-omitted-word-missing-power.md). Every higher
power maps continuously onto this one by projection. $\blacksquare$
