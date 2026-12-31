---
name: Avoiding low levels outside a finite block
kind: general
concerns: {properties: [countably-metacompact, sigma-locally-finite-network, sigma-discrete, lindelof, countable]}
status: lean
lean: TopologyByExample.TwinApex.finite_block_levels
---
## Statement

Suppose $X$ is partitioned into finite blocks. Write $B(x)$ for
the block containing $x$. Suppose there is a function
$h:X\to\mathbb N$ such that for each $x\in X$ and $k\in\mathbb N$
the set
$$
B(x)\cup\{y:h(y)>k\}
$$
is a neighbourhood of $x$.

Then $X$ is [countably metacompact](../properties/countably-metacompact.md)
and [σ-discrete](../properties/sigma-discrete.md), and has a
[σ-locally finite network](../properties/sigma-locally-finite-network.md).
Every [Lindelöf](../properties/lindelof.md) subspace of $X$ is
[countable](../properties/countable.md).

## Proof

Number the members of a countable open cover by distinct natural
numbers and assign each point to one member containing it. For
member $U_n$ let $S_n$ be the union of all blocks containing at least
one point assigned to $U_n$. Replace $U_n$ by
$$
U_n\cap\operatorname{int}\bigl(S_n\cup\{y:h(y)>n\}\bigr).
$$
Every point assigned to $U_n$ remains in this open set by the
neighbourhood hypothesis. A point $x$ can occur only when $n<h(x)$
or when some point of $B(x)$ was assigned to $U_n$. Both possibilities
give only finitely many indices, so the refinement is point finite.

For fixed $k$, every point has a neighbourhood meeting the level
$\{y:h(y)=k\}$ only in its own finite block. Hence the singletons
of this level form a locally finite family. Together these families
give a network. Number the points within each block without repetitions.
The points of any one level with any one number form a discrete
subspace, and these countably many subspaces cover $X$.

Finally, for each $k$ a Lindelöf subspace is covered by countably many
open sets each meeting level $k$ in finitely many points. It therefore
meets each level in a countable set and is itself countable. $\blacksquare$
