---
name: 'Compact-open tightness is the least bound on the size of $k$-subcovers'
kind: general
concerns:
  properties: [countable-tightness, k-lindelof, completely-regular, pseudometrizable]
status: lean
lean: TopologyByExample.BranchHedgehog.tightness_characterization
---
## Statement

The compact-open topology on the space $C(X,Y)$ of continuous maps has as a
subbase the sets of all $f$ with $f[K]\subseteq U$, for $K\subseteq X$ compact
and $U\subseteq Y$ open.
The *tightness* $t(Z)$ of a space $Z$ is the least infinite cardinal $\kappa$ such
that whenever $z\in\overline A$ for some $A\subseteq Z$, there is $B\subseteq A$
with $|B|\leq\kappa$ and $z\in\overline B$.
A *$k$-subcover* of a [$k$-cover](../properties/k-lindelof.md) is a subfamily
which is itself a $k$-cover.

Let $X$ be [completely regular](../properties/completely-regular.md). Let $Y$ be a
[pseudometric space](../properties/pseudometrizable.md) with a path whose first endpoint
has an open neighbourhood missing the other endpoint, and let $\kappa$ be an infinite
cardinal. Then $t(C(X,Y))\leq\kappa$ if and only if every $k$-cover of $X$ has a
$k$-subcover of cardinality at most $\kappa$.

## Proof

In one direction use the [bound obtained from a path in the target](compact-open-tightness-lower.md).
The other direction uses only
[uniform approximation on compact sets](compact-open-tightness-upper.md).
$\blacksquare$
