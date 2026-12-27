---
name: 'Gradings, developments and $G_\delta$ sets'
order: 8
status: lean
lean: TopologyByExample.LadderSystems.Data.development_equivalences
---
## Statement

Each of the following is equivalent to the existence of a grading.

* $X$ is [developable](../../../properties/developable.md).
* The set $P$ of all tips is a $G_\delta$.
* Every closed subset of $X$ is a $G_\delta$.

## Proof

*A grading suffices.* Let $r$ be a grading. At stage $k$ choose
for each $i$ a cutoff $f_k(i)\ge k$ so that every node on the
chosen tail has grade at least $k$. Use the open cover of all
$U(i,f_k(i))$ together with all node singletons. The star of
$p_i$ in this cover is contained in $U(i,k)$. The star of a node
$u$ is a singleton as soon as $k>r(u)$. This gives a development.

The intersection over $k$ of the unions of the chosen tip
neighbourhoods is $P$. More generally,
[every subset](subsets.md) is a $G_\delta$.

*Each condition gives a grading.* For the third condition use
[closedness of $P$](closed-tips.md). Given a development, at
each stage choose a covering member for each tip and take their
union. The intersection of these open sets is $P$, since every
node has singleton star at some stage.

Now write $P=\bigcap_j V_j$ with each $V_j$ open. For a node $u$
choose $r(u)$ with $u\notin V_{r(u)}$. On every ladder the tail eventually
lies in every one of $V_0,\ldots,V_k$ by [convergence](convergence.md).
The grades on that tail exceed $k$. $\blacksquare$
