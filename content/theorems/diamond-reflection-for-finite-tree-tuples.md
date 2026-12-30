---
name: Diamond gives simultaneous reflection for finite tuples of tree nodes
kind: general
concerns: {properties: [countable-chain-condition]}
status: lean
lean: TopologyByExample.ProjectivePowers.exists_tree
---
## Statement

Assume [diamond](../axioms/diamond.md). There is a
[free tree of integer sequences](diamond-reflection-for-pairs-of-tree-nodes.md)
with the following additional property. Write $u\le v$ when
the row named by $u$ is an initial segment of the row named
by $v$, allowing equality.

For every $n<\omega$ and every relation $R$ on $n$-tuples
of node names, there are arbitrarily high levels $\alpha$
with the following implication. Suppose $x_i:\omega_1\to\mathbb Z$
extends the row named by $(\alpha,\pi(i))$ for each $i<n$.
Call a tuple $q$ **compatible** with $\pi$ if
$\pi(i)=\pi(j)$ implies $q_i=q_j$.

Suppose that whenever $u_i$ are initial segments of $x_i$
strictly below $\alpha$, there is a compatible tuple $q$ with
$u_i\le q_i$ for all $i$ which also extends some member of $R$
coordinatewise. Then some tuple in $R$ already consists of
initial segments of the $x_i$ strictly below $\alpha$.

## Proof

Use the diamond construction of the
[free tree](diamond-reflection-for-pairs-of-tree-nodes.md).
Encode all finite tuples of names by countable ordinals. Each
guess at level $\alpha$ decodes to a relation for each finite
length.

At a nonzero limit start countably many branches, one from each
earlier node. List countably many tasks. Raise all the branches
above each earlier height in turn, and consider each finite
list $\pi$ of branch numbers, now allowing repetitions.
If there is a simultaneous extension below $\alpha$ on which
the indicated tuple extends a member of the guessed relation,
make that extension. Repeated branch numbers must receive
the same extension. If this is impossible, record the current
tuple of nodes as a witness to impossibility. At the end the
unions of the branches form the new level. Successor levels
still allow every integer as a next letter.

Given $R$, choose a level correctly guessing its codes and closed
under the following bounds. For each tuple of low names and each
list $\pi$, include the code of the tuple and the heights of one
choice of compatible extensions meeting $R$ whenever such a
choice exists. These give a club of closure points because
below each fixed countable height there are only countably
many bounds. Choose $\alpha$ in this club above any prescribed
level and require it to be a limit.

At the task for $\pi$, the assumed extension property gives
a compatible choice meeting $R$. By closure under the bounds
it could already be made below $\alpha$. Its witness in $R$
has a code in the guess. Thus the impossibility case could not
have occurred, and the branches meet a correctly guessed
member of $R$ below $\alpha$, as required.

For the usual pair condition, two rows differing before
$\alpha$ have different row numbers there, so compatibility is
automatic. If the two functions extend a pair in the relation,
one can extend any earlier initial segments along those same
functions to meet the pair. This recovers ordinary reflection
for pairs. $\blacksquare$
