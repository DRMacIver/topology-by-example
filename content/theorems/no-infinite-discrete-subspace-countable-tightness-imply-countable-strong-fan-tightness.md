---
name: Strong fan tightness when discrete subspaces are finite
kind: implication
hypotheses: [no-infinite-discrete-subspace, countable-tightness]
conclusion: countable-strong-fan-tightness
status: lean
lean: TopologyByExample.NoInfiniteDiscreteSubspace.strongFan
---
## Statement

Every space with [countable tightness](../properties/countable-tightness.md)
and [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md).

## Proof

Suppose $x\in\overline{A_n}$ for all $n\in\mathbb N$. If
$x\in\overline{\{y\}}$ for some $y\in A_n$, we can choose $y$ there
and make arbitrary choices elsewhere. Assume this never happens.

Let $H$ consist of all limits of sequences $(y_n)_{n\in I}$ with
$I\subseteq\mathbb N$ infinite and $y_n\in A_n$ for each $n\in I$.
We claim that $x\in\overline H$. Otherwise choose $u_n\in A_n$
recursively outside $\overline H$ and all $\overline{\{u_i\}}$ for
$i<n$. The union of these finitely many closed sets misses $x$, so
each choice is possible.

Start with $I=\mathbb N$. Pick $k\in I$. Since $u_k\notin H$,
$(u_n)_{n\in I}$ cannot converge to $u_k$. There is an open
neighbourhood of $u_k$ missing $u_n$ for infinitely many $n\in I$
with $n>k$. Replace $I$ by those indices and repeat. Each chosen
point has a neighbourhood missing all later ones, and we can delete
the closures of the earlier singletons from it. This gives an
infinite discrete subspace, proving the claim by contradiction.

Take a countable $C\subseteq H$ with $x\in\overline C$. For each
$y\in C$ fix a sequence as above converging to $y$, with index set
$I_y$. Thin the sets $I_y$ to pairwise disjoint infinite subsets by
enumerating $C\times\mathbb N$ and assigning to each pair $(y,n)$
an unused index in $I_y$. The resulting subsequences combine into
a single choice from each $A_n$ after filling any unused indices
arbitrarily. The closure of the chosen points contains $C$, hence
also $x$. $\blacksquare$
