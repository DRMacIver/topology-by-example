---
name: 'Hereditarily collectionwise normal spaces with the countable chain condition have countable spread'
kind: implication
hypotheses: [countable-chain-condition, hereditarily-collectionwise-normal]
conclusion: countable-spread
status: lean
lean: TopologyByExample.SatM.countableSpread_of_ccc_hereditarilyCollectionwiseNormal
---
## Statement

Every [hereditarily collectionwise normal](../properties/hereditarily-collectionwise-normal.md) space with the
[countable chain condition](../properties/countable-chain-condition.md) has
[countable spread](../properties/countable-spread.md). No separation axiom on points is assumed.

## Proof

Let $D \subseteq X$ be a discrete subspace. For each $d \in D$ choose an open set $U_d$ with
$U_d \cap D = \{d\}$, and let $W = \bigcup_{d \in D} U_d$, an open subspace of $X$. By hypothesis $W$ is
collectionwise normal.

For $d \in D$ put $F_d = \overline{\{d\}} \cap W$, a closed subset of $W$. If $d \ne d'$, then $d \notin F_{d'}$.
Indeed, if $d \in \overline{\{d'\}}$ then the open set $U_d$, which contains $d$, also contains $d'$, and then
$d' \in U_d \cap D = \{d\}$. In particular the sets $F_d$ are pairwise distinct. The family
$\{F_d : d \in D\}$ is discrete in $W$: a point of $W$ lies in some $U_{d_0}$, and $U_{d_0}$ meets $F_d$ only if
it meets $\overline{\{d\}}$, which forces $d \in U_{d_0}$ and hence $d = d_0$.

By collectionwise normality of $W$ there are pairwise disjoint sets $G_d \supseteq F_d$ open in $W$, hence open
in $X$. Each $G_d$ contains $d$, so it is nonempty. Thus $\{G_d : d \in D\}$ is a family of pairwise disjoint
nonempty open sets, indexed injectively by $D$. The countable chain condition makes it countable, so $D$ is
countable. $\blacksquare$

Since every separable space, and every space with a countable $\pi$-base, satisfies the countable chain
condition, the same conclusion holds for hereditarily collectionwise normal spaces that are separable or
have countable $\pi$-weight.
