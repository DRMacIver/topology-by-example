---
name: A copy of $\beta\mathbb N$ in a large separable compactum under the two-column principle
kind: implication
axioms: [cohen-two-columns]
hypotheses: [compact, t2, separable, ~cardinality-at-most-c]
conclusion: contains-beta-nat
status: lean
lean: TopologyByExample.CompactHausdorff.Cohen.containsBetaNat
references:
  - {source: juhasz-soukup-szentmiklossy-1996-cohen, locator: 'Lemma 4.9 and Theorem 4.11', note: 'the independent pairs argument, here using the coded initial families'}
---
## Statement

Assume the [two-column principle with coded initial families](../axioms/cohen-two-columns.md).
Every [separable](../properties/separable.md) [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) space $X$ of
[cardinality greater than the continuum](../properties/cardinality-at-most-c.md)
[contains a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md).

## Proof

*Finding pairs.* Take a sequence $d:\mathbb N\to X$ with dense range.
For each $x\in X$ let $\mathcal L_x$ consist of the subsets of $\mathbb N$
containing $d^{-1}(U)$ for some neighbourhood $U$ of $x$. These families
are filters, proper by density. Write $I,C_i$ for the data of the principle.
If each point $x$ could be distinguished from all other points by some
$\mathcal L_x\cap C_i$, choosing such an $i$ for each point would give an
injection $x\mapsto(i,\mathcal L_x\cap C_i)$ into a set of cardinality
at most $\mathfrak c$. Thus there is a point $x$ such that for every $i$
some $y_i\ne x$ satisfies $\mathcal L_{y_i}\cap C_i=\mathcal L_x\cap C_i$.

*Independence.* Choose disjoint closed neighbourhoods $U_i,V_i$ of
$x,y_i$ respectively. Put $A_i=d^{-1}(U_i)$ and $B_i=d^{-1}(V_i)$.
Suppose $E$ contains $A_j$ or $B_j$ for cofinally many $j$. Choose
such a $j$ so late that $E\in C_j$. Then $E\in\mathcal L_x$, since even
in the second case $E\in\mathcal L_{y_j}\cap C_j$. Thus the two-column
principle applies with filter $\mathcal L_x$. It yields $u$ such that
any finite selection from distinct labels $S\subseteq\mathbb N$, taking
one of $U_{u(S)},V_{u(S)}$ for each, has nonempty intersection.
Indeed $d$ sends a common integer to a point in the intersection.

*Embedding.* For each $n$ choose $x_n$ in $U_{u(S)}$ whenever $n\in S$
and in $V_{u(S)}$ whenever $n\notin S$, simultaneously for all $S$.
Compactness permits this by the preceding finite intersection property.
Extend $n\mapsto x_n$ continuously to $\beta\mathbb N$. Two distinct
ultrafilters contain complementary sets $S$ and $\mathbb N\setminus S$,
respectively. Their images belong to the disjoint closed sets
$U_{u(S)}$ and $V_{u(S)}$. The extension is therefore a continuous
injection from a compact space to a Hausdorff space, hence an embedding.
$\blacksquare$
