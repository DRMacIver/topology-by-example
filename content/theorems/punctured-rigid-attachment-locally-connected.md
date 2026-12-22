---
name: Punctured rigid attachments and local connectedness
kind: transfer
operator: punctured-rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~arg1.locally-connected
  - result.locally-connected
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.locally-connected
  - arg1.locally-connected
status: lean
lean: TopologyByExample.PuncturedRigidAttachmentOp.locallyConnected_transfer
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal N(K)$ be its [punctured rigid attachment](../operators/punctured-rigid-attachment.md). $\mathcal N(K)$ is [locally connected](../properties/locally-connected.md) if and only if $K$ is.

## Proof

*Only if.* The projection onto $K \times \{0\}$ is a retraction of
$\mathcal N(K)$, hence a quotient map, and local connectedness passes to quotient
spaces.

*If.* Then $\mathcal R(K)$ is
[locally connected](rigid-attachment-locally-connected.md), and $\mathcal N(K)$
is [dense in it](../operators/punctured-rigid-attachment.md). It is enough to
show that $U \cap \mathcal N(K)$ is connected for every connected open set
$U \subseteq \mathcal R(K)$.

Let $t = (d_n, z)$ be a tip, the far end of the edge $e$, and for
$\varepsilon > 0$ put $W = \{x \in \mathcal R(K) : x_e > 2^{-e} - \varepsilon\}$.
This open set consists of the last piece of $e$ and everything growing out of it,
and these sets form a neighbourhood base at $t$: edges starting close to the far
end of $e$, and all edges growing out of them, are short. Each point of
$W \cap \mathcal N(K)$ is joined, along its branch towards the root and without
leaving $W \cap \mathcal N(K)$, to the segment of $e$ above height
$2^{-e} - \varepsilon$ with its end removed. So $W \cap \mathcal N(K)$ is
connected.

Now let $U$ be connected and open, and suppose that $U \cap \mathcal N(K)$ is the
union of two disjoint non-empty relatively open sets $A$ and $B$. Every tip
$t \in U$ has a neighbourhood $W \subseteq U$ as above. The connected set
$W \cap \mathcal N(K)$, which is non-empty, lies in $A$ or in $B$. Adding to $A$
the tips for which it lies in $A$, and to $B$ the others, gives two disjoint
non-empty sets $A'$ and $B'$ covering $U$. They are open. Let $O \subseteq U$ be
open with $O \cap \mathcal N(K) \subseteq A$. For a tip $t \in O$ with its set
$W$, the set $W \cap O$ is a neighbourhood of $t$, so it meets the dense set
$\mathcal N(K)$ in a point of $A$; hence $t \in A'$, and $O \subseteq A'$. For a
tip $t \in A'$ with its set $W$, the same argument with $W$ in place of $O$ gives
$W \subseteq A'$. The same holds for $B'$, and this contradicts the
connectedness of $U$. $\blacksquare$
