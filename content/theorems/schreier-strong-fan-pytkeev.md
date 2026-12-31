---
name: T₁ spaces of countable strong fan tightness have the Pytkeev property under the selection principles for Schreier sets
kind: implication
hypotheses: [t1, countable-strong-fan-tightness]
conclusion: pytkeev
axioms: [schreier-principles]
status: lean
lean: TopologyByExample.Schreier.Principles.pytkeev
---
## Statement

Assume the [selection principles for Schreier sets](../axioms/schreier-principles.md).
Every [T₁](../properties/t1.md) space of
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
has the [Pytkeev property](../properties/pytkeev.md).

## Proof

Take $x\in\overline A\setminus A$. Applying strong fan tightness to
the constant sequence $A$ gives a countable subset whose closure contains
$x$. It is infinite since finite sets are closed. Enumerate it without
repetitions as $(x_i)$ and put
$$
J=\{B\subseteq\mathbb N:x\notin\overline{\{x_i:i\in B\}}\}.
$$
This is a proper ideal containing the finite sets. Call a set outside
$J$ positive. Every sequence of positive sets has a selector with
positive range, by strong fan tightness.

Suppose the Pytkeev conclusion fails for $A,x$. Then $J$ is *$\omega$-hitting*. That is, for any infinite sets
$Y_n\subseteq\mathbb N$, $n\in\mathbb N$, some member of $J$ meets every
$Y_n$ in an infinite set. Indeed, use all the sets $\{x_i:i\in Y_n,\ i>m\}$ as candidates. Some open
neighbourhood $U$ of $x$ contains none of these sets. Thus
$\{i:x_i\notin U\}\in J$ meets every $Y_n$ infinitely often.

We shall find a positive $S$ and a family $\mathcal F$ of size at most
$\aleph_1$ capturing the tests such that $B\cap S\in J$ for every
$B\in\mathcal F$. This suffices. For the bound $d$ given by the second
principle, choose $g(n)\in S$ above $d(n)$ with positive range, using
the selector property. All but finitely many terms then belong to a
single $B\cap S\in J$, a contradiction.

If $J$ captures the tests, take $S=\mathbb N$ and apply the first
principle to the families of blocks contained in $B$, for $B\in J$.
Choosing one representative $B$ per selected family gives $\mathcal F$.

Otherwise, let $(W_j)$ be tests witnessing this failure. For a function
$r$ call a set *fast* for $r$ if $i<j$ in the set implies $r(i)<j$.
There is a positive set fast for each prescribed $r$. Enumerate the
pairs $(n,j)$ in a sequence. At each pair choose a block $a_{n,j}\in W_j$
above all the integers $i$ and $r(i)$ with $i$ in an earlier block.
For each $n$, the union over $j$ is positive, since it contains a block
from every test in the witnessing sequence. Select one point per union
with positive range. Distinct chosen points come from different blocks,
so the range is fast for $r$.

For $B\in J$ and $f\in\mathbb N^{\mathbb N}$ consider the family
$$
H(B,f)=\{a\in\mathcal S:a\subseteq B\ \text{or }a
\text{ is not fast for }f\}.
$$
Each is closed under unions that are blocks. The collection of these
families meets the tests. Given tests $V_n$, consider
$Y_n=\{i:\exists a\in V_n,\ a\subseteq\{i\}\}$. Choose $B\in J$
meeting every infinite $Y_n$ by $\omega$-hitting, padding with
$\mathbb N$ as needed. When $Y_n$ is finite choose a block in $V_n$
above $n$ and all of $Y_n$. It has at least two points. Make $f(i)$
at least the largest point of every such chosen block with index $n\le i$,
so that none of these blocks is fast for $f$.

By the first principle retain at most $\aleph_1$ such families still
meeting the tests. Choose one representation for each and use
$\mathfrak b>\aleph_1$ to find $r$ eventually dominating all their
functions $f$. Take a positive $S$ fast for $r$ and use the family
$\mathcal F$ of the corresponding $B\cup(\mathbb N\setminus S)$.
For any tests $V_n$, apply the retained collection to all the tests
$$
\{a\cap S:a\in V_n,\ a\cap\{0,\ldots,m\}=\varnothing\},
\qquad n,m\in\mathbb N.
$$
Subsets of blocks are blocks. A single $H(B,f)$ meets all these tests.
Take $m$ beyond the exceptions to $f\le r$. Each intersection obtained
for this $m$ is fast for $f$, so it lies in $B$. Hence an entire block
of each $V_n$ lies in $B\cup(\mathbb N\setminus S)$, as required. $\blacksquare$ $\blacksquare$
