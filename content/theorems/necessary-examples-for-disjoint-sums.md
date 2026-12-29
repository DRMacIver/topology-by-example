---
name: Necessary examples for disjoint sums
kind: general
concerns: {operators: [sum]}
status: lean
lean: TopologyByExample.Slices.forall_realises_sum_iff_maximal_failures
---
## Statement

Let $I$ be a finite set of properties, each of which holds on a
[disjoint sum](../operators/sum.md) of two spaces if and only if it
holds on both summands. Write $S(X)$ for the set of properties in
$I$ that hold on $X$.

Let $\mathcal A$ be a family of subsets of $I$ containing $I$ itself.
It need not be closed under intersections. Suppose $(X_j)_{j\in J}$
is a collection of spaces with $S(X_j)\in\mathcal A$ for every $j\in J$.

Consider finite disjoint sums $X=X_{j_1}\sqcup\cdots\sqcup X_{j_m}$
with $m\ge 1$, allowing repetitions. Every member of $\mathcal A$
occurs as $S(X)$ for such a sum if and only if both conditions below hold.

* Some $X_j$ has every property in $I$.
* For each $P\in I$ and each inclusion-maximal member $M$ of
  $\{T\in\mathcal A:P\notin T\}$, some $X_j$ satisfies $S(X_j)=M$.

## Proof

By induction on the number of summands, $S(X)$ is the intersection of
the sets of properties of the summands.

*The conditions are necessary.* Take a sum giving $I$. Each summand
must have every property in $I$, and there is at least one summand.
Now take a sum giving $M$ as in the second condition. Some summand
$X_j$ fails $P$, since $P$ is absent from the intersection. Then
$M\subseteq S(X_j)$, and $S(X_j)$ belongs to $\mathcal A$ and
omits $P$. Maximality gives $S(X_j)=M$.

*The conditions suffice.* Fix $R\in\mathcal A$. Start with an example
having all the properties in $I$. For each $P\in I\setminus R$,
enlarge $R$ to a maximal member $M_P$ of $\mathcal A$ omitting $P$.
This is possible since $I$ is finite. Add a summand $X_j$ with
$S(X_j)=M_P$ for each such $P$. All summands have every property in
$R$, and each property outside $R$ fails on at least one summand.
Thus the sum gives exactly $R$, including when $R=I$ and the initial
example suffices. $\blacksquare$
