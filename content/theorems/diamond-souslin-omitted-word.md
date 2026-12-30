---
name: Diamond gives finite families of binary Souslin trees with one forbidden word
kind: general
axioms: [diamond]
concerns: {properties: [lindelof-square, omega-lindelof]}
status: lean
lean: TopologyByExample.ProjectivePowers.exists_family
---
## Statement

Assume [diamond](../axioms/diamond.md) and let $I$ be a finite set with
$|I|\ge2$. There are

* rows $r_{\alpha,n}:\omega_1\to\mathbb Z$ with all the properties in the
  [reflection theorem for finite tuples](diamond-reflection-for-finite-tree-tuples.md),
* surjections $e_i:\mathbb Z\to\{0,1\}$ for $i\in I$, and
* names $m_i(\xi)$ of nodes for $i\in I$ and $\xi<\omega_1$

with the following properties.

* No integer $k$ satisfies $e_i(k)=0$ for all $i\in I$.
* For every proper subset $J$ of $I$ and all $b_i\in\{0,1\}$ for $i\in J$,
  some integer $k$ satisfies $e_i(k)=b_i$ for all $i\in J$.
* Every family $(u_i)_{i\in I}$ of names equals $(m_i(\xi))_{i\in I}$ for
  arbitrarily large $\xi<\omega_1$.

Such data determine a space as follows. For a name $u=(\alpha,n)$ let
$p_i(u)$ be the binary sequence of length $\alpha$ obtained by applying
$e_i$ to each letter of the node $r_{\alpha,n}\restriction\alpha$. The
sequences $p_i(u)$ form a
[normal binary Souslin tree](../axioms/binary-souslin-tree.md) $T_i$, by the
[projection argument](diamond-binary-tree-reflecting-pairs.md). Let $X_i$ be
the [tree with marker coordinates](souslin-marker-control-of-pairs.md) given
by $T_i$, the map $\xi\mapsto p_i(m_i(\xi))$ and a one-point colour space.
Thus the code $b_x\in2^{\omega_1}$ of a node $x$ of height $\alpha$ retains
the letters of $x$ below $\alpha$, and for $\xi\ge\alpha$ it has $b_x(\xi)=1$
exactly when $x=p_i(m_i(\xi))$. The [topological sum](../operators/sum.md)
$X_I=\bigsqcup_{i\in I}X_i$ is called a *sum of binary projections*.

## Proof

Map $\mathbb Z$ onto the finite set of words in $\{0,1\}^I$ with at least one
entry $1$, and let $e_i(k)$ be the entry at $i$ of the word assigned to $k$.
Any prescription on a proper subset of $I$ extends to such a word by putting
$1$ at every other index. Since $|I|\ge2$, each $\{i\}$ is a proper subset,
so each $e_i$ takes both values.

Take the rows from the
[reflection theorem for finite tuples](diamond-reflection-for-finite-tree-tuples.md).
There are $\aleph_1$ names, hence $\aleph_1$ families of names indexed by
$I$. Partition $\omega_1$ into $\aleph_1$ unbounded sets and assign one
family to each set. $\blacksquare$

The powers $X_I^m$ with $m<|I|$ are
[Lindelöf](souslin-omitted-word-lower-powers.md), while $X_I^I$
[is not](souslin-omitted-word-missing-power.md). The
[Souslin parity sum](../spaces/souslin-parity-sum/index.md) uses three
projections and a different set of permitted words.
