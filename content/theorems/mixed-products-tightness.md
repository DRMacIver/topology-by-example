---
name: Prescribing where mixed products of Boolean groups have high tightness
kind: general
concerns:
  operators: [product, countable-power]
  properties: [omega-bounded, admits-topological-group-structure, countable-tightness, t2]
status: lean
lean: TopologyByExample.MixedPowers.exists_groups_all_products
---
## Statement

A Boolean group is an abelian group in which $x+x=0$ for every $x$.
Let $I$ be finite and $U\subseteq\mathbb N^I$ upward closed in the
coordinatewise order, with $0\notin U$. Put $M=\mathfrak c^{++}$ and
$L=M^+$. There are nontrivial [Hausdorff](../properties/t2.md)
[$\omega$-bounded](../properties/omega-bounded.md) Boolean topological
groups $G_i$ for $i\in I$ such that for $a\ne0$,
$$
 t\left(\prod_{i\in I}G_i^{a_i}\right)=
 \begin{cases}
 L & a\in U,\\
 M & a\notin U.
 \end{cases}
$$
More generally, for a nonempty set $J$ and $f:J\to I$, the
[tightness](tightness-of-arbitrary-products.md) of $\prod_{j\in J}G_{f(j)}$
is $\max\{|J|,L\}$ if some finite subset of $J$ has multiplicities in $U$,
and $\max\{|J|,M\}$ otherwise. The multiplicity of $i$ on $F\subseteq J$
is $|F\cap f^{-1}(i)|$.

## Proof

Use the [group construction by additive observations](https://topologybyexample.com/journal/00099/).
Its input consists of finite Boolean groups $V_i$ and a nonempty set of
letters $S\subseteq\prod_i V_i$. For a nonzero vector $a$ the resulting
product has tightness $L$ precisely when there exist linear maps
$p_i:V_i\to\mathbb F_2^{a_i}$ whose combined kernel misses $S$. Otherwise
its tightness is $M$.

Let $T$ be the finite set of minimal elements of $U$, finite by Dickson's
lemma. Give $V_i$ one block of $b_i$ bits for each $b\in T$. A letter
belongs to $S$ if, for each $b$, at least one of the blocks indexed by
$b$ is nonzero. This condition is possible because $0\notin T$.

If $a\in U$, choose $b\in T$ below $a$. Reading the $b$-blocks and
padding with zeros gives suitable maps. Conversely, if $a\notin U$,
for each $b\in T$ choose $i$ with $b_i>a_i$. For any proposed maps,
the restriction of $p_i$ to that block kills a nonzero vector. Put this
vector in the block and fill the unused blocks with zeros. These choices
for distinct $b$ use disjoint blocks. Their sum is a letter in $S$
killed by every $p_i$. This also works for $U=\varnothing$, when the
zero letter suffices.

The [formula for tightness of arbitrary products](tightness-of-arbitrary-products.md)
now gives the assertion for $J$. $\blacksquare$
