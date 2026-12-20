---
name: Splicing injective paths using countable indistinguishability classes
kind: general
concerns:
  properties: [pseudonormal, connected, locally-injectively-path-connected, injectively-path-connected]
status: lean
lean: TopologyByExample.SmallClassRetraction.paths
---
## Statement

Suppose that in a [pseudonormal](../properties/pseudonormal.md) space
the closure of each point is compact and each class of topologically
indistinguishable points is countable. If the space is
[connected](../properties/connected.md) and
[locally injectively path connected](../properties/locally-injectively-path-connected.md),
it is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

The closure of $x$ contains a minimal nonempty closed subset $M$.
Indeed, compactness gives nonempty intersection for any descending
chain of nonempty closed subsets, so Zorn's lemma applies. Every
point of $M$ has closure $M$, so the points of $M$ are indistinguishable.
Hence $M$ is countable.

If a closed set $F$ misses the closure of $x$, pseudonormality separates
$M$ and $F$ by disjoint open sets. The one containing $M$ contains $x$
and its closure misses $F$. Consequently the relation
$$aRb \quad\Longleftrightarrow\quad
  \overline{\{a\}}\cap\overline{\{b\}}\ne\varnothing$$
is closed. Indeed, for an unrelated pair first take a neighbourhood of
$a$ whose closure misses the closure of $b$, then one of $b$ whose
closure misses the closure of the first neighbourhood.

The [path splicing argument](pseudonormal-t0-submetacompact-connected-locally-injectively-path-connected-implies-injectively-path-connected.md)
now applies. Closedness of $R$ gives the extremal parameters at which
to join two injective paths through a common specialisation. For
unrelated endpoints $a,b$, the open complement of the section $Rb$
contains the closure of $a$, giving room to reroute near $a$, and
likewise near $b$. Thus equality or joinability by an injective path
is transitive. The classes are open by the local hypothesis, so
connectedness gives the conclusion. $\blacksquare$
