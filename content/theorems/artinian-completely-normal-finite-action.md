---
name: The action on indistinguishability classes of a completely normal Artinian space
kind: general
concerns:
  properties: [artinian, completely-normal, finite-homeomorphism-group]
status: lean
lean: TopologyByExample.ArtinianSpace.finite_nhds_actions
---
## Statement

Let $X$ be [Artinian](../properties/artinian.md) and
[completely normal](../properties/completely-normal.md). Homeomorphisms
of $X$ onto itself induce only finitely many distinct permutations of
the classes of topologically indistinguishable points.

## Proof

Write $[x]$ for the class of $x$. A homeomorphism $h$ preserves
indistinguishability in both directions, so $[x] \mapsto [h(x)]$
is a permutation of the classes.

Choose a [finite cofinal set](artinian-subsets-have-finite-cofinal-sets.md)
$F \subseteq X$. For each $a \in F$ there are
[only finitely many possibilities](artinian-orbit-indistinguishability-classes.md)
for $[h(a)]$.
It suffices to show that these choices determine the induced permutation.

Suppose $[h(a)]=[g(a)]$ for every $a \in F$. For any $x \in X$ choose
$a \in F$ with $x \in \overline{\{a\}}$. Then $h(x)$ and $g(x)$
both lie in $\overline{\{h(a)\}} = \overline{\{g(a)\}}$.
They are [comparable by complete normality](completely-normal-comparable-specialisations.md)
and are in the same orbit. Hence
[they are indistinguishable](artinian-comparable-orbit-points.md),
as required. $\blacksquare$
