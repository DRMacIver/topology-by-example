---
name: Continuous self-maps of the two grids
status: lean
lean: TopologyByExample.ForwardGrid.original
order: 1
---
## Statement

Every continuous self-map of the [grid with the forward topology](../index.md)
is continuous for the [original grid topology](../../kannan-grid/index.md).

## Proof

Each inclusion of $K$ into the forward grid is continuous. Restrict
a continuous self-map to such a copy and project the result to $K$.
The projection is [continuous](../t2.md), so the composite is
[constant or the identity](../../kannan-rajagopalan-hart/countable-endomorphisms.md).

If it is constant with value $t$, the
[reduced labels at $t$](../t2.md) of the images are locally constant
for each modulus. By [connectedness](../../kannan-rajagopalan-hart/connected.md)
they are constant. The labels for all moduli together distinguish
points over $t$, so the restriction is constant.

Suppose the composite is the identity. For any $t\in K$ the reduced
labels at $t$ of the images are locally constant on the domain obtained
by deleting the marked positions other than $t$. This domain is
connected. Indeed, any nonempty relatively clopen subset $U$ is open
in $K$. By the [tree propagation argument](../../kannan-rajagopalan-hart/countable-endomorphisms.md)
it meets an odd tree, and its closure reaches nonroots of the adjacent
even trees. Only roots were deleted, so those nonroots belong to $U$.
Meeting an even tree forces $U$ to meet both adjacent odd trees.
Thus $U$ meets every tree, so $+\infty$ lies in its closure and
belongs to $U$.

The image of $+\infty$ determines a unique copy. At every $t$, the
images of $t$ and $+\infty$ give the same reduced labels at $t$ for
all moduli. Hence the image of $t$ is the point at $t$ in that copy.
The restriction is a copy inclusion.

Both kinds of restriction are continuous for the original topology.
Since that topology is final for the copy inclusions, the self-map
is continuous in it. $\blacksquare$
