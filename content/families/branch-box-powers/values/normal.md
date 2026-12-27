---
property: normal
value: false
status: lean
lean: TopologyByExample.BranchBox.rich_not_normal
lean_proof: 'TopologyByExample.BranchBox.rich_not_normal h_cantor'
when: [cantor]
references:
  - source: van-douwen-1975-box-products
    locator: 'pp. 127–132'
    note: 'A nonnormal box product with one factor the irrationals and the others convergent sequences.'
---
Choose a continuous injection $e:2^{\mathbb N}\to A$.
Use the [tree of tests](../results/tree.md) it determines. Given
$y\in\mathbb N^{\mathbb N}$, follow the path of successive choices
$y(0),y(1),\ldots$. At its visited levels mark the prescribed
words. At other levels $n$ put a word with a nonzero entry at $n$,
which no test can match. Write $w(y)$ for the sequence of words
so obtained.

Work with points $(w,t)$ whose letter at position $n$ is
$(n,w_n,t(n))$. The [closed graph](../results/graph.md)
$$
K=\{(w(y),y): y\in\mathbb N^{\mathbb N}\}
$$
lies in the open set $G$ where some single test succeeds infinitely
often. Indeed every path has a test fitting all its nodes.

Suppose $K\subseteq U$ with $U$ open. For each $y$ choose a bound
$q(y)$ from a basic neighbourhood of $(w(y),y)$ inside $U$.
Whenever $t$ agrees with $y$ below $q(y)$, the point $(w(y),t)$
still belongs to $U$, since tests ignore the data.

By the [Baire argument](../results/cylinder.md) choose $t$ and $i$
such that $q(y)\le i$ densely on the cylinder determined by $t$
below $i$. Follow $t$ for just $i$ choices, then use only words
matching no tests. Keep the data $t$. This stopped point lies
outside $G$.

Consider a neighbourhood of the stopped point with bound $N$ and
tests $F$. At the split after $i$ choices, each test in $F$ fits
at most one child. Choose a child numbered at least $N$ which none
fits. Choose $y$ in the dense set giving this next choice.
Then $(w(y),t)\in U$. All added marks are above $N$, and no
test in $F$ fits any of them. Thus $(w(y),t)$ belongs to the
prescribed neighbourhood. The stopped point lies in $\overline U$.

In a normal space the closed set $K$ would have an open
neighbourhood whose closure lies in $G$. $\blacksquare$
