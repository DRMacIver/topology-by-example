---
name: 'Small-diagonal targets distinguish only countably many split pairs'
kind: general
concerns:
  properties: [small-diagonal, lindelof, t1]
status: lean
lean: TopologyByExample.SplitLuzin.countable_distinguished
---
## Statement

Let $S\subseteq\mathbb R$ and let $A$ be a
[Lindelöf](../properties/lindelof.md) subspace of the
[split refinement](split-line-omega-covers.md) $T(S)$. If
$f:A\to Y$ is continuous and $Y$ is a [$T_1$ space](../properties/t1.md)
with a [small diagonal](../properties/small-diagonal.md), then only
countably many pairs $(x,y)\in A^2$ have the same label and satisfy
$f(x)\ne f(y)$. These are the pairs formed by the two copies
$s^-,s^+\in A$ of a label $s$ with $f(s^-)\ne f(s^+)$.

## Proof

First consider any set $P\subseteq A^2$ of pairs with equal label
whose closure misses the diagonal. For each $x\in A$ take a basic
relative neighbourhood $V_x$ with $V_x^2\cap P=\varnothing$. Away
from the label of $x$, each $V_x$ contains both copies present in
$A$ of every label it meets. Hence every pair of $P$ whose first
coordinate belongs to $V_x$ has the label of $x$. Countably many
$V_x$ cover $A$, so $P$ is countable.

Now take $P$ to be all pairs with equal label and distinct images.
If $(f\times f)(P)$ is uncountable, the small diagonal gives an
uncountable subset whose closure misses the diagonal. Pulling back
to $P$ contradicts the first paragraph. Thus there are countably many
image pairs. Each such pair is closed and off the diagonal, so its
preimage in $P$ is countable by the same argument. $\blacksquare$
