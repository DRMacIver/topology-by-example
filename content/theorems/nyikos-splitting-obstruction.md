---
name: A separable space of size at most $\mathfrak s$ with no regular first countable countably compact extension
kind: general
status: lean
lean: TopologyByExample.Nyikos.exists_splitting_counterexample
concerns:
  properties: [zero-dimensional, first-countable, separable, t2, regular, countably-compact]
references:
  - {source: bardyla-nyikos-zdomskyy-2025, locator: "Proposition 5.2", note: "The proposition obstructs dense embeddings into regular first countable feebly compact spaces. The construction with isolated triples obstructs every embedding into a regular first countable countably compact space."}
---
## Statement

There is a [zero-dimensional](../properties/zero-dimensional.md),
[separable](../properties/separable.md),
[first countable](../properties/first-countable.md) Hausdorff space
of cardinality at most the [splitting number](../axioms/splitting-number-aleph-one.md)
$\mathfrak s$ which embeds in no [regular](../properties/regular.md)
first countable [countably compact](../properties/countably-compact.md) space.

## Proof

*The space.* Fix a splitting family $\mathcal S$ of size $\mathfrak s$.
For sets of natural numbers write $A\equiv_k B$ if they agree below
$k$. Adjoin to $\mathcal S$ all triples $(j,F,n)$ with $j,n\in\mathbb N$
and $F$ a finite subset of $\mathbb N$. The triples are isolated.
At $A\in\mathcal S$ take the decreasing neighbourhood base $U_k(A)$,
$k\in\mathbb N$, consisting of

- the $B\in\mathcal S$ with $B\equiv_k A$, and
- the triples with $j\ge k$ and $F\equiv_k A$, subject to the further
  condition that if $F\equiv_j A$ then $n\notin A$.

Suppose $B\in U_k(A)$ is a member of $\mathcal S$ different from $A$.
Take $\ell\ge k$ large enough that $A$ and $B$ disagree below $\ell$.
Then $U_\ell(B)\subseteq U_k(A)$. In fact, for a triple in
$U_\ell(B)$, the set $F$ must differ from $A$ below $\ell\le j$.
This verifies the base condition. If $B\notin U_k(A)$, the sets
$U_k(B)$ and $U_k(A)$ are disjoint. Thus the basic sets at members
of $\mathcal S$ are clopen and separate any two such members. Each
triple can be excluded by taking $k>j$, so the isolated singletons
are clopen too. This gives a zero-dimensional first countable
Hausdorff space.

The countable set of triples is dense. For a given $U_k(A)$ take
$j=k+1$ and choose $F$ agreeing with $A$ below $k$ and disagreeing
at $k$. Then $(j,F,0)\in U_k(A)$. Since
[$\mathfrak s$ is infinite](bounding-dominating-splitting-numbers.md),
the size bound follows.

*Simultaneous limits.* Suppose the space is a subspace of a regular
first countable countably compact space $Y$. Every sequence in $Y$
has a [cluster point](../properties/countably-compact.md), and a
decreasing countable neighbourhood base there gives a convergent
subsequence. Apply [sequential compactness of countable products](countable-product-sequentially-compact.md)
to the sequence whose $n$th term has coordinate $(j,F,n)$ at $(j,F)$.
There is one strictly increasing sequence $(n_m)$ of indices such
that $(j,F,n_m)$ converges in $Y$ for every $(j,F)$.

*The contradiction.* Choose $A\in\mathcal S$ splitting
$\{n_m:m\in\mathbb N\}$. Take an open set $W$ in $Y$ whose intersection
with the subspace is $U_0(A)$. By regularity, $A$ has a closed
neighbourhood $V$ in $Y$ contained in $W$. Choose $k$ such that
$U_k(A)\subseteq V$. Set $F=A\cap\{i:i<k\}$. The sequence
$(k,F,n_m)$ has infinitely many terms in $V$, those with $n_m\notin A$,
and infinitely many outside $W$, those with $n_m\in A$.
Its limit must lie in both $V$ and $Y\setminus W$ since both are
closed. This contradicts $V\subseteq W$. $\blacksquare$
