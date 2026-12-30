---
name: A covering theorem for spaces indexed by a Souslin tree
kind: general
concerns: {properties: [hereditarily-lindelof, second-countable]}
status: lean
lean: TopologyByExample.ProjectiveTree.Presentation.hereditarily_lindelof
---
## Statement

Let $T$ be a normal Souslin tree with countable levels, height
$\omega_1$ and no uncountable antichain. Write $s\le t$ for
extension and $\uparrow s$ for the cone of extensions including
$s$. Suppose $p:T\to X$ is onto and $q:X\to Y$ is continuous
with $Y$ second countable. Call $q(p(x))$ the colour of $x$.

Assume every colour occurs in every cone. Suppose also that whenever
$p(x)\in U$ with $U$ open, there are $s\ge x$ and an open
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
