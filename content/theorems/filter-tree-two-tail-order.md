---
name: 'The filter tree of the final segments of two linear orders without largest elements has the topology of a lexicographic order'
kind: general
concerns: {properties: [linearly-orderable, locally-orderable]}
status: lean
lean: TopologyByExample.FilterTree.Sided.order_topology
---
## Statement

Let $L$ and $R$ be disjoint nonempty linear orders with no largest element.
Let $\mathcal F$ consist of all $A\subseteq L\cup R$ that contain
$\{x\in L:x\ge a\}$ for some $a\in L$ and $\{y\in R:y\ge b\}$ for some
$b\in R$. Order the finite words over $L\cup R$ lexicographically, where the
end of a word counts as a symbol $\mathrm{end}$ and the symbols are ordered as
$$
L+\{\mathrm{end}\}+R^{\mathrm{op}}.
$$
The topology of the [filter tree](filter-tree-monotonically-normal.md) of
$\mathcal F$ is the order topology of this linear order.

## Proof

Write $C(s)$ for the cone of all words with prefix $s$. Each child cone at $s$ is entirely before or entirely after $s$
according to its side. Distinct child cones are ordered by their
labels. Any word outside $C(s)$ compares with every extension of
$s$ as it compares with $s$, since the first difference occurs
before $s$ ends.

For $x<s$ the ray $(x,\infty)$ contains every right child cone at
$s$. It also contains all sufficiently late left child cones. If
$x$ lies outside $C(s)$ this holds for every left child. If $x$
belongs to a left child cone, use all strictly larger left labels.
They contain a final segment since there is no largest left label.
The other ray is open by the same argument on the right.

Conversely, take a basic star at $s$ and labels $a\in L$, $b\in R$
above which all labels on the respective sides, including $a,b$,
are allowed. The interval between the two children $sa,sb$ contains
$s$ and lies inside $C(s)$. Any word in this interval other than
$s$ lies in a left child cone labelled at least $a$ or a right
child cone labelled at least $b$ in the original order of $R$.
Hence the interval lies in the star. $\blacksquare$

In particular the filter tree is
[linearly orderable](../properties/linearly-orderable.md).
