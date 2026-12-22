---
name: Homeomorphisms permute the blocks
status: lean
lean: TopologyByExample.WordSum.homeomorphism_form
order: 1
when: [reduced]
---
## Statement

Suppose that no block with a greatest element is immediately followed by a block with a least
element, and that $B$ is empty if $N$ and $Z$ are. Let $h$ be a homeomorphism of $X$. Then there are
an integer $k$ and, for each block $I$, an integer $s_I$, equal to $0$ unless $I$ is $\mathbb{Z}$,
such that

* $h$ maps each block $I$ given by $A$, $N$ or $B$ to itself,
* $h$ maps each block $I$ given by $Z$ to the block $k$ places later, which is a block of the same
  kind, and
* on each block $I$, regarded as a set of integers, $h$ is the map $x\mapsto x+s_I$.

Here $\mathbf{1}$ is regarded as $\{0\}$, and $\omega$ and $\omega^*$ as the integers $n\ge0$ and
$n\le0$.

## Proof

The homeomorphisms of $X$ are the
[automorphisms of the order](../../../theorems/alexandrov-chain-linear-order.md).

*Homeomorphisms permute the blocks.* Suppose that $y$ is the immediate successor of $x$. If $x$ and
$y$ lay in different blocks, then $x$ would be the greatest element of its block, $y$ the least
element of its block, and no block would lie between them, contrary to the hypothesis. So
immediate successors lie in the same block. Any two elements of one block are joined by finitely many
steps to an immediate successor or predecessor. Hence $h$ maps each block into a block. The same
holds for $h^{-1}$, so $h$ induces an automorphism $\varphi$ of the ordered set of blocks.

*The automorphism on each block.* If $h$ maps $I$ onto $I'$, it is an isomorphism of these two sets of
integers that preserves immediate successors. So it has the form $x\mapsto x+s_I$. This is possible
only if $I$ and $I'$ are of the same kind, and $s_I=0$ unless this kind is $\mathbb{Z}$.

*The blocks given by $A$ and $N$.* These form a well-ordered initial segment of the set of blocks. If
$\varphi$ moved one of them, let $I$ be the first that it moves. Both $\varphi$ and $\varphi^{-1}$ fix
all earlier blocks, so $\varphi(I)$ and $\varphi^{-1}(I)$ are not earlier than $I$. But one of them is,
since $\varphi$ moves $I$ and preserves the order. This is a contradiction.

*The blocks given by $B$.* These form a finite final segment, and the same argument applies with the
order reversed.

*The blocks given by $Z$.* These are the remaining blocks, so $\varphi$ permutes them. If $Z$ is empty,
take $k=0$. Otherwise they are ordered like the integers, and the automorphisms of the integers are the translations. $\blacksquare$
