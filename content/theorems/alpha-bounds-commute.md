---
name: 'The row bounds principle after a further ground-model ccc forcing'
kind: general
status: lean
lean: TopologyByExample.Forcing.RowBounds.System.commute
---
## Statement

Let $M$ be a countable transitive model of ZFC, $\kappa=\omega_2^M$
and $b(j)=j$ for $j<\omega$. In $M$ take
$e:\kappa\times\omega\to\kappa$ satisfying the
[list conditions](alpha-scheduled-bounds.md) with $b$ and the
[closure property](alpha-bounds-closure.md).
Put $P=P(e)$, the [comparison forcing](alpha-bounds-forcing.md).
Let $Q$ be a forcing poset in $M$ with the
[countable chain condition](../glossary/forcing.md) there.

Let $G$ be $P$-generic over $M$ and $H$ be generic over $M[G]$
for the same ground order $Q$, with its original set of conditions.
Then $M[G][H]$ satisfies the
[row bounds principle](alpha-scheduled-bounds.md).

## Proof

We interchange the filters so that the comparison forcing comes
last. This will give bounds even for the functions added by $Q$.

*The joint filter.* Order $P\times Q$ coordinatewise. If
$E\subseteq P\times Q$ is dense and belongs to $M$, then for
each $q\in Q$ the set
$$
 \{p\in P:\exists q'\le q,\ (p,q')\in E\}
$$
is dense in $P$ and belongs to $M$. Hence in $M[G]$ the set
$\{q'\in Q:\exists p\in G,\ (p,q')\in E\}$ is dense in $Q$.
It meets $H$. Thus $G\times H$ is generic over $M$.

*Reversing the order.* The filter $H$ is generic over $M$
since the order $Q$ is unchanged. For a dense subset of $P$
in $M[H]$, take a $Q$-name $\dot A$ and a condition $q_0\in H$
forcing its density. Below $(\mathbf 1_P,q_0)$ it is dense to have
$(p,q)$ with $q$ forcing $p\in\dot A$. Indeed, given $r\in P$ and
$s\le q_0$, the condition $s$ forces that some ground condition
$p\le r$ belongs to $\dot A$, so a strengthening $q\le s$ decides
such a witness. The product generic meets this dense requirement below
$(\mathbf 1_P,q_0)$, so $G$ meets $\dot A^H$. This proves that
$G$ is generic over $M[H]$. By [minimality of generic extensions](../glossary/forcing.md)
both iterated extensions are the least transitive model of ZFC
extending $M$ and containing the two filters. Thus
$M[G][H]=M[H][G]$.

*The comparison forcing in $M[H]$.* Because $Q$ has the countable
chain condition in $M$, the ordinal $\omega_2$ is still $\kappa$.
The finite tables on these labels are the same in both models.
Their defining tests use the fixed lists, ordinals and natural
numbers, so the set of conditions, extension order and greatest
condition are unchanged. The earlier-label inequalities persist,
as do [coverage of countable ranges](alpha-bounds-covers.md)
and [closure under countable sections](alpha-bounds-preservation.md).
We can therefore [force the principle](alpha-bounds-principle.md)
over $M[H]$ with $G$. The equality of the two extensions gives
the claim. $\blacksquare$
