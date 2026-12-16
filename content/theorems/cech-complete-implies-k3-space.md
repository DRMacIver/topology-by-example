---
name: 'Čech-complete spaces are $k_3$-spaces'
kind: implication
hypotheses: [cech-complete]
conclusion: k3-space
status: lean
lean: TopologyByExample.CompactTests.three_of_cech
---
## Statement

Čech-complete spaces are $k_3$-spaces.

## Proof

Let $X$ be [Čech complete](../properties/cech-complete.md). Suppose
$A\subseteq X$ has closed trace on each compact subspace, all of which
are Hausdorff. We show that every $x\in\overline A$ belongs to $A$.

*Compact sets at $x$.* Take neighbourhoods $U_n(y)$ as in the
[cover criterion](cech-complete-cover-criterion.md). By regularity choose
closed neighbourhoods $F_n\subseteq U_n(x)$ of $x$ and put
$K=\bigcap_n F_n$. Whenever $D\subseteq X$ has $D\setminus F_n$ finite
for every $n$, the set $K\cup D$ is compact. Indeed, take an ultrafilter
on $X$ containing $K\cup D$. If principal it converges to its defining
point in $K\cup D$. Otherwise it contains each $F_n$, since only
finitely many points of $K\cup D$ lie outside $F_n$. Thus it converges
in $X$ by the criterion, and the limit belongs to all the closed $F_n$.
Taking $D=\varnothing$ gives compactness of $K$.

*Excluding a missing point.* Suppose $x\notin A$. The set $A\cap K$ is
compact and hence closed in $X$. Choose a closed neighbourhood $W$ of
$x$ disjoint from $A\cap K$. For each $n$ take
$$
a_n\in A\cap W\cap\bigcap_{i\le n}F_i,
$$
possible since $x\in\overline A$. Put $D=\{a_n:n\in\mathbb N\}$.
Then $K\cup D$ is compact by the first part. Therefore
$D=(K\cup D)\cap A\cap W$ is compact by the hypothesis on $A$.
But the closed sets $D\cap F_i$ have the finite intersection property
and empty intersection, a contradiction. $\blacksquare$
