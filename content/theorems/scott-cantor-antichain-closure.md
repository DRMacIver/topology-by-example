---
name: Cantor antichains in the closure of a compact antichain
kind: general
concerns:
  properties: [first-countable, locally-compact, scott, d-space, contains-cantor-set]
status: lean
lean: TopologyByExample.FirstCountableScott.cantor_in_antichain_closure
---
## Statement

Let $X$ be a [first-countable](../properties/first-countable.md)
[locally compact](../properties/locally-compact.md)
[Scott](../properties/scott.md) [$d$-space](../properties/d-space.md).
Suppose an open set $O$ contains an uncountable compact antichain
$K$ in the [specialisation order](../glossary/specialisation-preorder.md).
There is a compact antichain $C$ homeomorphic to
[Cantor space](../spaces/cantor-set/index.md) with
$$
C\subseteq O\cap\overline K.
$$
It has a common lower bound in $O$. Every upper bound of $K$
is an upper bound of $C$, since principal ideals are closed.

## Proof

By the [cardinality dichotomy](compact-antichain-dichotomy.md),
there is a continuous surjection $p$ from a relatively closed
subset of $K$ onto Cantor space. Restrict the domain to a minimal
closed subset $M$ still mapping onto Cantor space. Indeed, for a
decreasing chain of possible domains each fibre still meets their
intersection by compactness. Zorn's lemma applies.

Every nonempty relatively open $V\subseteq M$ has image with
nonempty interior. The image of $M\setminus V$ is compact, hence
closed in Cantor space, and is proper by minimality. Its nonempty
open complement is contained in $p(V)$. Thus $V$ cannot be
irreducible, since its image would then be an irreducible subset
of a Hausdorff space, a singleton.

Put $A=\overline M$ in $X$. No nonempty relatively open subset of
$A$ is irreducible either. Otherwise its trace on the dense subspace
$M$ would be irreducible. Indeed, two nonempty relatively open sets
in the trace extend to open sets in the original subset, whose
nonempty open intersection must meet $M$.

The closed subspace $A$ [inherits the Scott topology of a dcpo](closed-subspace-scott-d-space.md),
first countability and local compactness. Every nonempty open set
there contains two disjoint nonempty opens. Apply the
[binary tree construction](first-countable-locally-compact-scott-cantor.md)
inside $O\cap A$, taking all dense open sets equal to $A$.
It gives an embedded Cantor set with a common lower bound in
$O\cap A$. Its points are pairwise incomparable, since Cantor space
is $T_1$ and the specialisation order restricts to subspaces.
$\blacksquare$

It can be necessary to pass to the closure. In a
[first-countable example](scott-antichains-without-cantor-copies.md)
the original compact antichain admits no uncountable second-countable
subspace.
