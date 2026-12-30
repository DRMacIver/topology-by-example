---
name: Diamond gives simultaneous reflection for finite tuples of tree nodes
kind: general
axioms: [diamond]
status: lean
lean: TopologyByExample.ProjectivePowers.exists_tree
references:
  - source: handbook-set-theoretic-topology
    locator: "Chapter 6 (Todorčević), Theorem 6.6, p. 268"
    note: "a full Souslin tree under diamond"
---
## Statement

Assume [diamond](../axioms/diamond.md). There are rows
$r_{\alpha,k}:\omega_1\to\mathbb Z$ for $\alpha<\omega_1$ and $k<\omega$
which have the two properties in the
[reflection theorem for pairs of nodes](diamond-reflection-for-pairs-of-tree-nodes.md)
and the further property below. As there, the name $u=(\alpha,k)$ denotes
the node $r_{\alpha,k}\restriction\alpha$ of height $\alpha$, and a function
*extends* $u$ if it agrees with this row below $\alpha$. Write $u\le v$ when
the node named by $u$ is an initial segment of the node named by $v$,
possibly equal to it.

Let $n<\omega$ and let $R$ be a set of $n$-tuples of names. An $n$-tuple $q$
of names *meets* $R$ if some $p\in R$ satisfies $p_i\le q_i$ for all $i<n$.
Given $\pi:n\to\omega$, call $q$ *compatible* with $\pi$ if $\pi(i)=\pi(j)$
implies $q_i=q_j$.

There are arbitrarily large $\alpha<\omega_1$ for which the following holds
for every $\pi:n\to\omega$ and all functions $x_i:\omega_1\to\mathbb Z$
extending $(\alpha,\pi(i))$ for $i<n$. Suppose that for every $n$-tuple $u$
of names of heights below $\alpha$ such that each $x_i$ extends $u_i$, there
is a tuple $q$ compatible with $\pi$ which meets $R$ and satisfies
$u_i\le q_i$ for all $i<n$. Then some $p\in R$ consists of names of heights
below $\alpha$ such that each $x_i$ extends $p_i$.

## Proof

Modify the recursive construction in the
[reflection theorem for pairs of nodes](diamond-reflection-for-pairs-of-tree-nodes.md).
Encode all finite tuples of names by countable ordinals. Each
guess at level $\alpha$ decodes to a relation for each finite
length.

At a nonzero limit start countably many branches, one from each
earlier node. List countably many tasks. Raise all the branches
above each earlier height in turn, and consider each finite
list $\pi$ of branch numbers, now allowing repetitions.
If there is a simultaneous extension below $\alpha$ for which
the indicated tuple meets the guessed relation,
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
