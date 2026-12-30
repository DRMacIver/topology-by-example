---
name: 'A tightness bound for compact-open maps into a pseudometric space'
kind: general
concerns:
  properties: [countable-tightness, k-lindelof, pseudometrizable]
status: lean
lean: TopologyByExample.BranchHedgehog.tightness_of_small_subcovers
---
## Statement

Let $X$ be any space and $Y$ a
[pseudometric space](../properties/pseudometrizable.md).
Suppose every [$k$-cover](../properties/k-lindelof.md)
of $X$ has a $k$-subcover of cardinality at most the
infinite cardinal $\kappa$. Then $t(C(X,Y))\leq\kappa$
in the compact-open topology.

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
