---
name: 'Small $k$-subcovers bound the compact-open tightness of maps into a pseudometric space'
kind: general
concerns:
  properties: [countable-tightness, k-lindelof, pseudometrizable]
status: lean
lean: TopologyByExample.BranchHedgehog.tightness_of_small_subcovers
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

Let $X$ be any space, $Y$ a [pseudometric space](../properties/pseudometrizable.md) and
$\kappa$ an infinite cardinal. If every $k$-cover of $X$ has a $k$-subcover of cardinality
at most $\kappa$, then $t(C(X,Y))\leq\kappa$.

## Proof

Let $f$ be in the closure of $\mathcal A\subseteq C(X,Y)$.
The compact-open topology for a pseudometric target is the
topology of uniform convergence on compact subsets. Thus for
each $n\in\mathbb N$ the open sets
$$
U_{n,g}=\{x:d(g(x),f(x))<1/(n+1)\},\qquad g\in\mathcal A,
$$
contain every compact set in some member.

For each $n$ choose at most $\kappa$ maps preserving this
property. If some $U_{n,g}$ is the whole space, choose just
$g$. Otherwise use the hypothesis on $k$-covers. The union
of the chosen families has cardinality at most $\kappa$.
It still approximates $f$ at every prescribed accuracy on
every compact set, so $f$ lies in its closure. $\blacksquare$
