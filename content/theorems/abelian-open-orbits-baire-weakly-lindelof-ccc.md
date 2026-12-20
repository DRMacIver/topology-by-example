---
name: Cellularity of Baire spaces with open orbits and commuting homeomorphisms
kind: implication
hypotheses: [open-orbits, weakly-lindelof, abelian-homeomorphism-group, baire, countable-pi-character]
conclusion: countable-chain-condition
status: lean
lean: TopologyByExample.OpenOrbitsSpace.ccc
---
## Statement

Suppose $X$ is [Baire](../properties/baire.md),
[weakly Lindelöf](../properties/weakly-lindelof.md) and of
[countable π-character](../properties/countable-pi-character.md).
If the [homeomorphism group is abelian](../properties/abelian-homeomorphism-group.md)
and its [orbits are open](../properties/open-orbits.md), then $X$
satisfies the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

The orbits form a disjoint open cover. A countable subfamily with
dense union must include them all. Fix an orbit $O$ and a point
$p\in O$. Take a countable local π-base $(B_n)$ at $p$ in $O$.
For each $n$, the translates of $B_n$ cover $O$. Adjoining the open
complement and using weak Lindelöfness, retain countably many translates
with dense union in $O$.

For nonempty open $W\subseteq O$ put
$$
F_n=\{x\in O:h(x)\in\overline W\text{ whenever }h(p)\in B_n\},
$$
where $h$ ranges over the homeomorphisms of $X$. These sets are closed
in $O$ and cover $W$. Indeed, given $g(p)\in W$, choose
$B_n\subseteq g^{-1}(W)$. Then $h(p)\in B_n$ implies
$h(g(p))=g(h(p))\in W$.

By the Baire property some $F_n$ contains a nonempty open set $V$.
Choose a retained translate $t(B_n)$ meeting $V$, say at $t(h(p))$.
Two disjoint open sets $W,W'$ cannot use the same pair $(n,t)$.
Otherwise, with the corresponding choices $V,h$ and $V',h'$, the point
$h'th(p)=hth'(p)$ lies in both $h'(V)$ and $h(V')$. These open sets
lie in $\overline W$ and $\overline{W'}$ respectively. Their
intersection would be a nonempty open set meeting $W$ and then
meeting $W'$ inside $W$, a contradiction. There are only countably
many pairs per orbit. $\blacksquare$
