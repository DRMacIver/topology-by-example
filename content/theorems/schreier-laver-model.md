---
name: Selection principles for Schreier sets in the Laver model
kind: general
status: lean
lean: TopologyByExample.Forcing.LaverBlocks.principles_laver
references:
  - source: miller-tsaban-laver
    locator: '§3, before Theorem 3.2 and Lemmas 3.3 and 3.5'
    note: The iteration, the value of the bounding number and the related reflection argument for splitting families.
---
## Statement

Start with a countable transitive model of ZFC and
[CH](../axioms/ch.md). In the extension by the countable support
iteration of Laver forcing of length $\omega_2$, the
[selection principles for Schreier sets](../axioms/schreier-principles.md)
hold.

## Proof

Use the notation and the iteration facts in the proof of the
[small subfamily theorem for $\omega$-hitting families](laver-model.md).
In particular $\mathfrak b>\aleph_1$. We give the two arguments
specific to blocks. Fix an injective coding of the blocks by natural
numbers in the ground model. The family of blocks is unchanged
throughout the iteration.

### Reflecting collections of families

Consider a collection as in the first principle in the final extension.
As in the reflection argument of the small subfamily theorem, take at
stage $\alpha$ the members given by names and membership witnesses
supported below $\alpha$. These approximations increase and exhaust
the collection. Tests, countable sequences of tests and families of
blocks are all coded by reals. Each stage below $\omega_2$ satisfies
CH, so the witnesses for all sequences of tests at a given stage
belong to some later approximation. Take an ordinal $\alpha<\omega_2$
of uncountable cofinality closed under these bounds. Each sequence of
tests at $\alpha$ occurs earlier. Hence the approximation at $\alpha$
meets the tests there, and has size at most $\aleph_1$. Closure under
admissible unions is absolute.

We explain why this approximation continues to meet the tests. Use
the countable support preservation argument of the same theorem, with
the following changes. The indices of the columns are codes of blocks,
and in place of the tail above $m$ use the codes of blocks disjoint
from $\{0,\ldots,m\}$. A family $H$ that is to meet all the tests
of a countable elementary submodel must also be closed under admissible
unions. The latter condition is absolute. The successor and limit
arguments for composing master conditions use only that the sets of
indices are fixed and that one can make the columns indexed by $H$
predense. Here is the one-step argument establishing that fact.

Take a Laver tree $T$ and a table $(D_a)_{a\in\mathcal S}$ in the
submodel. For each $m$ the union of the columns indexed by blocks
above $m$ is dense. Label nodes of $T$ at and above the stem by
blocks, allowing several labels at a node. A label $a$ at $t$ has
rank zero if $D_a$ is predense below some subtree with stem $t$.
Allow label $a$ at countable rank $\xi>0$ if for every $n$ there
is a child $t^\frown k$, $k>n$, with a label $b$ of lower rank
containing $a$ and with $b\setminus a$ above $n$. The whole rank
relation belongs to the submodel.

For fixed $m$, every node at or above the stem has a label above $m$.
Indeed, if infinitely many children have such labels, take a
subsequence of their labels converging in $2^{\mathbb N}$. Its limit
$a$ is a block, since violation of the size bound has a finite
witness. It is above $m$. Eventually the labels contain $a$ and
agree with it through any prescribed integer. Their countably many
ranks have a strict countable upper bound, giving the parent a label.
Thus at a node without such a label we could prune to a Laver tree
without any such labels, contradicting density by taking a condition
in a column above $m$ and looking at its stem.

The stem labels therefore form a test in the submodel. Take a label
in $H$ and a witnessing rank in the submodel. At positive rank the
possible differences $b\setminus a$ for lower-rank child labels as
above, even with any lower bound on $k$, form another test there.
Choose a difference in $H$. Closure under admissible unions gives
$b\in H$, and its rank can again be chosen in the submodel.
Induction now supplies subtrees at infinitely many children, with
the desired predensity. Joining them gives a pure strengthening at
the parent. At rank zero the subtree can be chosen in the submodel
by elementarity. As in the hitting argument, fuse these requirements
together with the dense sets of the submodel. This is the master
condition required for preservation.

### Bounding selections

A family $\mathcal F$ of at most $\aleph_1$ sets of integers in the
final extension belongs to some intermediate stage. If it captures
the tests in the final model, it already does so at that stage, by
absoluteness for each sequence of tests there. Write $d$ for the next
Laver real. It eventually dominates the identity. We use the following
fact about this single forcing step.

Suppose $L_n$ are finite lists of integers in the one-step extension
with lengths bounded by a ground-model function $w(n)$. Some
$B\in\mathcal F$ contains, for all sufficiently large $n$, every
entry of $L_{n+1}$ above $d(n)$, provided each $L_n$ is a subset
of $\{0,\ldots,d(n)\}$. To see this, start with any condition forcing
these bounds. At a node $t$ of length $n$ above the stem, each
child $t^\frown k$ fixes $d(n)=k$. By pure decision among finitely
many possibilities decide $L_n$ there. Fusion by levels does this
throughout a stronger tree. Write $L(t,k)$ for the decisions.
At each $t$ pass to infinitely many children along which the lists
converge as subsets of $\mathbb N$ to a finite root $R_t$ of size
at most $w(n)$. Thus entries outside $R_t$ tend uniformly to infinity.

For each edge consider
$$
(L(t,k)\setminus R_t)\ \cup\
(R_{t^\frown k}\setminus\{0,\ldots,k\}).
$$
Its size is bounded by $w(n)+w(n+1)$, so after dropping finitely many
children these are blocks. They form a test at each node, even after
imposing any lower bound on $k$. Apply capture to all these tests
at once. Retaining just the edges whose blocks are contained in the
resulting $B$ leaves a Laver tree. Two consecutive edges show that
every entry of the second list above the first edge index is in $B$,
whether it belongs to the second root or lies outside it. This proves
the fact by density.

Finally, given $g$ in the final extension with $g(i)>d(i)$, form
$$
E_n=\{g(i):i\le n,\ g(i)\le d(n)\}.
$$
The codes of the $E_n$ have a bound in the one-step extension. [Localization](laver-localization.md) puts them on lists of at most
$v(n)$ possibilities there, for a function $v$ in the ground model. Discard impossible sizes and
values and take the union of the possible sets at each coordinate.
This gives $L_n$ as above with $w(n)=(n+1)v(n)$ and $E_n\subseteq L_n$.
For each sufficiently large $i$ take the first $k>i$ with
$d(k)\ge g(i)$. Then $g(i)\in L_k$ and $g(i)>d(k-1)$, so $g(i)\in B$.
This proves the second principle. $\blacksquare$
