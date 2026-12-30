---
name: Two extension tests for reflecting a relation on pairs of nodes
kind: general
status: lean
lean: TopologyByExample.ProjectiveParity.reflect_rel
---
## Statement

Consider a tree of integer sequences given by rows $r_{\alpha,n}$
with the two properties in the
[reflection theorem for pairs of nodes](diamond-reflection-for-pairs-of-tree-nodes.md).
Its nodes are represented by names $u=(\alpha,n)$, where $\alpha$ is the
height of $u$. For any set $R$ of ordered pairs of names there are
arbitrarily large $\alpha<\omega_1$ with the following property. Let $u,v$
have heights at least $\alpha$ and suppose

* some pair of extensions of $u,v$ belongs to $R$, and
* each common predecessor of $u,v$ has an extension $w$ with
  $(w,w)\in R$.

Then $u,v$ have predecessors $s,t$ of heights below $\alpha$
with $(s,t)\in R$. Extensions and predecessors may include the
original nodes.

## Proof

Let $D=\{w:(w,w)\in R\}$. First choose a level $\beta$ such that
every node of height at least $\beta$ extending a member of $D$
extends a member of $D$ of height below $\beta$. For this, take
$\beta>0$ reflecting the set of all pairs whose second member is
in $D$. Given a node of height at least $\beta$ extending a member
of $D$, pair it with a node of height at least $\beta$ with a
different first letter, which exists by splitting and extension.
Reflection gives the required member of $D$ in the second place.

Now take a level $\alpha>\beta$ reflecting $R$, both levels being
above any prescribed bound.

If $u,v$ differ before $\alpha$, apply reflection to the pair
of extensions in the first hypothesis. The resulting witnesses
are low enough to be predecessors of $u,v$ themselves.

Otherwise take their common predecessor at level $\alpha$ and
apply the second hypothesis to obtain $w$. The choice of $\beta$ gives a
predecessor $r$ of $w$ below $\beta$ with $(r,r)\in R$.
It precedes both $u$ and $v$. $\blacksquare$
