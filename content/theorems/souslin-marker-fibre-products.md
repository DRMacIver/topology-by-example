---
name: Products of different colour fibres in the Souslin tree construction
kind: general
concerns: {properties: [lindelof, lindelof-square, hereditarily-lindelof]}
status: lean
lean: TopologyByExample.ProjectiveTree.Data.not_lindelof_fibres
---
## Statement

Let $T$ be a [normal binary Souslin tree](../axioms/binary-souslin-tree.md),
let $h(x)<\omega_1$ be the length of the sequence $x\in T$, and let $Y$ be
a topological space. Take maps $m:\omega_1\to T$ and $c:\omega_1\to Y$ all
of whose fibres are unbounded. Extend each $x\in T$ to
$b_x\in 2^{\omega_1}$ by setting, for $\xi\ge h(x)$, $b_x(\xi)=1$ exactly
when $m(\xi)=x$. Let $X$ be the set $T$ with the topology induced by
$x\mapsto(b_x,c(h(x)))\in 2^{\omega_1}\times Y$, as in the [realization
theorem](souslin-colours-realization.md), and call $q(x)=c(h(x))$ the
*colour* of $x$.

If $u,v\in Y$ are distinct, then $q^{-1}(u)\times q^{-1}(v)$ is not
[Lindelöf](../properties/lindelof.md).

## Proof

The codes $b_x$ are distinct, since a sufficiently large $\xi$ with
$m(\xi)=x$ distinguishes $b_x$ from the code of any other given node.
For each $\xi<\omega_1$ take the open set of pairs $(x,y)$ with
$b_x(\xi)\ne b_y(\xi)$. These sets cover $q^{-1}(u)\times q^{-1}(v)$,
since points of different colours are distinct.

Given countably many indices, choose a node whose height exceeds
all of them. It has extensions $x$ and $y$ of colours $u$ and $v$,
since the fibres of $c$ are unbounded and every node has extensions
of every greater countable length. The codes of $x$ and $y$ agree at
all the chosen indices, because the corresponding letters are
inherited from the common predecessor. Thus no countable subfamily
covers the product. $\blacksquare$
