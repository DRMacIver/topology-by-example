---
name: Countable selections on pairs with an early disagreement
kind: general
concerns: {properties: [hereditarily-lindelof, second-countable]}
status: lean
lean: TopologyByExample.ProjectiveFree.pair_control
---
## Statement

Let $T$ be a [normal binary Souslin tree](../axioms/binary-souslin-tree.md),
let $h(x)<\omega_1$ be the length of the sequence $x\in T$, and let $Y$ be
a topological space. Take maps $m:\omega_1\to T$ and $c:\omega_1\to Y$ all
of whose fibres are unbounded. Extend each $x\in T$ to
$b_x\in 2^{\omega_1}$ by setting, for $\xi\ge h(x)$, $b_x(\xi)=1$ exactly
when $m(\xi)=x$. Let $X$ be the set $T$ with the topology induced by
$x\mapsto(b_x,c(h(x)))\in 2^{\omega_1}\times Y$, as in the
[realization theorem](souslin-colours-realization.md). Call $X$ a *tree with
marker coordinates*, $Y$ its *colour space*, $b_x$ the *code* of $x$ and
$q(x)=c(h(x))$ the *colour* of $x$. The *cone* at a node consists of
the node and all its extensions.

Suppose $Y$ is [second countable](../properties/second-countable.md)
and $T$ [reflects pairs](diamond-binary-tree-reflecting-pairs.md).

For any family of open subsets of $X^2$ and any $i<\omega_1$
there are a countable subfamily and a level $\beta$ with the
following property. Suppose $(x,y)$ belongs to the original
union, both heights are at least $\beta$, and
$b_x(i)\ne b_y(i)$. A single member of the subfamily contains
all $(z,w)$ where $z,w$ are predecessors of $x,y$ respectively,
both still at or above $\beta$, and
$q(z)=q(x)$, $q(w)=q(y)$. Predecessors may be the nodes
themselves.

## Proof

Fix a countable basis for $Y$. For each ordered pair of basic
open sets $B,C$, consider the relation on $(s,t)$ saying that
one family member contains the whole product of their cones
restricted to colours in $B,C$, respectively. Reflect each
relation at coordinate $i$ and choose $\beta$ bounding all
the resulting levels. Below $\beta$ there are countably many
pairs of nodes. For every relevant pair and every applicable
$B,C$ choose one witnessing family member.

Around a given $(x,y)$ choose a basic open rectangle inside
the witnessing open set. On each side force its finitely
many bit tests by passing to a higher cone extending the
given node. Refine the two colour conditions to basic sets
$B,C$ containing the given colours. The two new roots belong
to the relation for $B,C$, and their letters at $i$ differ
since this coordinate is already below the two original heights.
Reflection gives a pair of predecessors below $\beta$. They are
also predecessors of $x,y$, and of $z,w$ for every stated pair
$(z,w)$, whose heights are at least $\beta$. Their chosen family
member therefore contains $(z,w)$. $\blacksquare$
