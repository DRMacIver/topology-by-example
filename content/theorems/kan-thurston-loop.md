---
name: An acyclic aspherical finite order with a lifted loop
kind: general
concerns: {properties: [finite, acyclic, aspherical, finite-fundamental-group], spaces: [higman-four-block-complex]}
status: lean
lean: TopologyByExample.KanThurston.seed_nonempty
---
## Statement

There are finite orders $H$ and $J$ with their upper-set topologies,
$H$ [acyclic](../properties/acyclic.md) and
[aspherical](../properties/aspherical.md), and $J$
[contractible](../properties/contractible.md), with the following data.

* There are $l,r\in J$, $b\in H$ and a monotone map $h:J\to H$
  taking both $l$ and $r$ to $b$.
* There is a [flat labelling](order-actions-injective.md) $T$ of $H$
  by permutations of a nonempty set $K$. There are permutations
  $D_j$ of $K$ for $j\in J$ such that $D_l=1$ and
  $D_{j'}=T_{h(j)h(j')}D_j$ whenever $j\le j'$.
* There is a function $t:K\to\mathbb Z$ satisfying
  $t(D_r k)=t(k)+1$ for every $k\in K$.

## Proof

Take the opposite of the order defining the
[four-block complex](../spaces/higman-four-block-complex/index.md).
Reversal preserves the order complex. By McCord comparison it gives
a finite order $H$ which is
[acyclic](../spaces/higman-four-block-complex/acyclic.md) and
[aspherical](../spaces/higman-four-block-complex/aspherical.md).
Its fundamental group $G$ contains an
[element of infinite order](../spaces/higman-four-block-complex/finite-fundamental-group.md)
$g$.

Use the labelling by loop classes obtained by choosing paths from
a basepoint $b$ as in the [action criterion](order-actions-injective.md).
Take $K=G$ with labels acting by left multiplication. Subdivide a loop
representing $g$ into finitely many paths in principal open sets.
Replace each such path by the two comparable steps via the least
element of its open set. This preserves the transport.

Make a finite zigzag $J$ with a separate vertex for each visit,
including separate starting and ending vertices. Between consecutive
vertices insert one point above both, mapping it to the larger of
the two visited points. This defines a monotone $h$. The order is
contractible. Raise the final vertex to the preceding peak and then
lower that peak to the previous vertex, repeating until one vertex
remains. Each move is a monotone map comparable to the identity.
The cumulative transports $D_j$ satisfy the required identities, and
$D_r$ acts by left multiplication by $g$.

In every orbit under this translation choose one representative $s$.
Set $t(g^n s)=n$. Infinite order makes the exponent unique and the
translation increases it by one. $\blacksquare$
