---
name: Weak first countability after adding a countable cofinite layer
kind: transfer
operator: countable-cofinite-layer
rule: iff-all
property: weakly-first-countable
status: lean
lean: TopologyByExample.CofiniteLayer.weak_iff
---
## Statement

The [countable cofinite layer extension](../operators/countable-cofinite-layer.md)
of $X$ is [weakly first countable](../properties/weakly-first-countable.md)
if and only if $X$ is.

## Proof

Let $B_n(x)$ be a decreasing weak base at each $x\in X$. Enumerate the
added points as $D=\{d_i:i\in\mathbb N\}$ and put $T_n=\{d_i:i\ge n\}$.
Use the decreasing sets
$$
V_n(x)=B_n(x)\cup T_n\quad(x\in X),\qquad
V_n(d_i)=\{d_i\}\cup T_n.
$$
Each nonempty open set $U$ contains a tail. Its trace on $X$ is open,
so at each $x\in U\cap X$ increasing the index if necessary gives
$V_n(x)\subseteq U$. A tail also suffices at each $d_i\in U$.
Conversely, a nonempty set passing these tests contains a tail and
has open trace on $X$, hence is open.

For the reverse implication, intersect the extension's weak basic sets
at points of $X$ with $X$. Each open $W$ in $X$ passes the resulting
tests because $W\cup D$ is open. If $W$ passes the tests, then
$W\cup D$ passes the original tests at points of $W$ and also at
points of the open set $D$. Thus $W\cup D$ is open and so is its
trace $W$. $\blacksquare$
