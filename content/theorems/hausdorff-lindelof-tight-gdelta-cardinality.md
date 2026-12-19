---
name: Counting $G_\delta$ points in Hausdorff Lindelöf spaces of countable tightness
kind: implication
hypotheses: [lindelof, countable-tightness, t2, gdelta-points]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.SmallNetworks.hausdorff
lean_proof: "@TopologyByExample.SmallNetworks.hausdorff X t h1 h2 h3 h4"
---
## Statement

Every [Lindelöf](../properties/lindelof.md)
[Hausdorff](../properties/t2.md) space of
[countable tightness](../properties/countable-tightness.md) with
[$G_\delta$ points](../properties/gdelta-points.md) has
[cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

For each $x$, choose open neighbourhoods $P_n(x)$ such that
$\bigcap_n\overline{P_n(x)}=\{x\}$. Indeed, $X\setminus\{x\}$
is a countable union of closed sets and hence Lindelöf. Cover it by
open sets each disjoint from some neighbourhood of $x$, take a
countable subcover and use the corresponding neighbourhoods, adding
copies of $X$ if needed.

For a countable set $B$, each $x\in\overline B$ is determined by
the sequence $(P_n(x)\cap B)_n$, since the closures of these traces
intersect in $\{x\}$. Thus $|\overline B|\le\mathfrak c$. By countable
tightness the same bound holds for the closure of any set of size at
most $\mathfrak c$, which has at most $\mathfrak c$ countable subsets.

Construct an increasing chain of closed sets $H_\alpha$ of size at
most $\mathfrak c$ for $\alpha<\omega_1$. At each stage take the union
of the earlier sets. For each countable family of $P_n(x)$ with centres
in that union which fails to cover $X$, adjoin a point missed by the
family. Take the closure to obtain $H_\alpha$. There are at most
$\mathfrak c$ families to consider at each stage.

The union $H$ of the chain is closed, since each countable subset of
$H$ lies in one stage and $X$ has countable tightness. If $q\notin H$,
cover $H$ by sets $P_n(x)$ with $x\in H$ missing $q$. Since $H$ is
Lindelöf, countably many suffice. Their centres all occur by some
stage, so a later stage adds a point missed by this cover of $H$,
a contradiction. Hence $X=H$ has size at most $\mathfrak c$. $\blacksquare$
