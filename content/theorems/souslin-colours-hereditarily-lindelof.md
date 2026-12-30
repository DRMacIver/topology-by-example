---
name: A covering theorem for spaces indexed by a Souslin tree
kind: general
concerns: {properties: [hereditarily-lindelof, second-countable]}
status: lean
lean: TopologyByExample.ProjectiveTree.Presentation.hereditarily_lindelof
---
## Statement

Let $T$ be a nonempty partially ordered set whose elements, called
nodes, have heights $h(x)<\omega_1$. Suppose that the nodes below
a node $x$, including $x$ itself, form a chain with exactly one
node at each height $\alpha\le h(x)$, and that $h$ is increasing
along this chain. Suppose further that $T$ is a normal splitting
Souslin tree, in the following sense.

- Every node $x$ has a node above it at each height $\beta$ with
  $h(x)\le\beta<\omega_1$.
- If $s<x$, some node $y\ne x$ with $y>s$ has the same height as $x$.
- Distinct nodes of the same limit height have different sets of
  strict predecessors.
- Every set of pairwise incomparable nodes is countable.

The *cone* at $s$ is $\uparrow s=\{x\in T:x\ge s\}$. Suppose
$p:T\to X$ is onto and $q:X\to Y$ is continuous with $Y$
[second countable](../properties/second-countable.md). Call $q(p(x))$
the *colour* of $x$.

Assume that $q(p(\uparrow s))=Y$ for every node $s$. Suppose also that
whenever $p(x)\in U$ with $U$ open, there are $s\ge x$ and an open
neighbourhood $V$ of the colour of $x$ with
$$
p(\uparrow s)\cap q^{-1}(V)\subseteq U.
$$
Then $X$ is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md).

## Proof

Fix any open family $\mathcal U$ in $X$ and a countable basis
$(B_n)$ in $Y$. For each $n$ let $A_n$ consist of the nodes $s$
for which $p(\uparrow s)\cap q^{-1}(B_n)$ is contained in a single
member of $\mathcal U$. The minimal nodes of $A_n$ form a
countable antichain. For each of them choose one such member.
Choose a countable ordinal $\alpha$ above the heights of all these
minimal nodes for all $n$.

Suppose $p(x)\in\bigcup\mathcal U$ and $x$ has height at least
$\alpha$. By the neighbourhood hypothesis and the basis property,
some $s\ge x$ belongs to $A_n$ for some $n$ with
$q(p(x))\in B_n$. Choose a minimal node $v$ of $A_n$ below $s$.
Since $v$ and $x$ are both predecessors of $s$ and $v$ has lower
height, $v\le x$. Thus the member chosen for $v$ covers $p(x)$.

Only countably many points can remain uncovered, since all come
from below $\alpha$. Add one member for each remaining point.
This gives a countable subfamily with the original union, which
suffices for every subspace to be Lindelöf. $\blacksquare$
