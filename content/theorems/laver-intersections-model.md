---
name: Finite intersections after iterating Laver forcing
kind: general
status: lean
lean: TopologyByExample.Forcing.LaverMasks.principles_laver
references:
  - source: repovs-zdomskyy-productively-hurewicz
    locator: '§2'
    note: 'The use of intermediate stages and finite sets of limits in the Laver model for Hurewicz spaces.'
---
## Statement

Start with a countable transitive model of ZFC and [CH](../axioms/ch.md).
The extension by the countable support iteration of Laver forcing of
length $\omega_2$ satisfies the
[selection principle for finite intersections together with the selection principles for Schreier sets](../axioms/laver-intersections.md).

## Proof

The [principles for Schreier sets](schreier-laver-model.md) have
already been established for this iteration. Fix $\mathcal H$ and
$(D_n)$ satisfying the hypotheses for finite intersections in the
final model. Call $f$ a bound for $(A_i)$ if it satisfies the two
conditions in the hypothesis.

### An intermediate model

Use the [reflection argument for this iteration](laver-model.md).
Choose an intermediate model $M$ containing $(D_n)$ such that for
every $(A_i)$ in $M$ some bound $f$ in $M$ works for the whole
family $\mathcal H$ in the final model. Indeed, each sequence
$(A_i)$ and its bound are coded by reals. Every intermediate
stage satisfies CH, so all the sequences there have bounds in
some common later stage. Take a stage of uncountable cofinality
closed under these choices and late enough to contain $(D_n)$.
Each real at this stage occurred earlier.

Let $d$ be the next Laver real. We prove that this very $d$ gives
the conclusion. We use [localization](laver-localization.md) over $M[d]$ for
functions in the final model.

### Finite lists at each node

For each $x\in\mathcal H$ there is a table in $M$ assigning to each
finite sequence $t$ of natural numbers a finite family $B(t)$ of
subsets of $\mathbb N$. For every assignment of precisions $m(t)$
in $M$, the following holds for all sufficiently large $n$.
Writing $t=d\upharpoonright n$, we have $m(t)\le d(n)$ and some
$u\in B(t)$ agrees with $x$ below $m(t)$.

To see this, fix in $M$ an injective coding of finite subsets of
$\mathbb N$ by natural numbers. At bound $k$ use the greatest
$r\le k$ for which every subset of $\{0,\ldots,r-1\}$ has code
at most $k$. Code the restriction of $x$ to that initial segment,
using $0$ if there is no such $r$. Each fixed precision becomes
available at every sufficiently large bound. Apply this with
$k=d(n)$. Localization places the codes on lists $L_n$ in $M[d]$ of size at
most $w(n)$, for some function $w$ in $M$. Discard entries above $d(n)$.

Read names for these lists on a Laver tree over $M$. Above a node
$t$ of length $n$ extending the stem, the immediate successor
$t^\frown k$ fixes $d(n)=k$. Pure decision among finitely many
possibilities decides $L_n$ there. Fusion by levels makes all
these decisions simultaneously. For each $t$, thin the successors
to an infinite subsequence on which all decoded entries approach
a finite family $B(t)$ in $2^{\mathbb N}$. Indeed, for nonempty
lists take one entry from each, pass to a convergent subsequence
by compactness and repeat on the remaining lists. Infinitely many
empty lists allow immediate thinning to those lists. Unused codes
may be decoded as the empty set.

This construction takes place in $M$ and works below any condition
forcing the bounds on the lists, so we may take a resulting tree
in the generic filter. At each node and each fixed precision,
all sufficiently late successors give a code for which this
precision is available, and every decoded entry agrees to this
precision with a member of $B(t)$. Given $m(t)$ in $M$, removing
finitely many successors at every splitting node secures this
agreement at precision $m(t)$. The same pruning is possible below
every stronger condition, starting at its stem. By genericity
the agreement holds eventually on the branch, proving the claim.

### A common integer

Fix a nonempty finite $\mathcal E\subseteq\mathcal H$. Take one
table per $x\in\mathcal E$ and form the rowwise unions $B(t)$.
This is still a table in $M$ and works for every $x\in\mathcal E$.
Give the pairs $(t,u)$ with $u\in B(t)$ distinct integer indices
$i(t,u)$ in $M$. Take $A_{i(t,u)}=u$ and fill unused entries by
empty sets. Let $f\in M$ be a bound for this sequence.

Mark the entries $u\in B(t)$ for which $f(i(t,u))=0$. Each contains
a member of $\mathcal H$, so the marked entries have a common
integer $j(t)$ in $D_{|t|}$, even if there are no marks. The least
such integer can be chosen in $M$, since the test uses only the
table, the indices, $f$ and $(D_n)$. In $M$ choose $m(t)>j(t)$
at least as large as all $f(i(t,u))$ for $u\in B(t)$.

For all sufficiently large $n$, each $x\in\mathcal E$ agrees below
$m(t)$ with some $u\in B(t)$, where $t=d\upharpoonright n$. Only
finitely many indices are exceptional in the second condition on
$f$ for any of these finitely many $x$. Since the indices are
distinct, all sufficiently late rows avoid the exceptions. The
agreement then forces $u$ to be marked. Hence
$j(t)<m(t)\le d(n)$ belongs to $D_n$ and to every $x\in\mathcal E$.

For the empty intersection, $d$ eventually dominates the function
$n\mapsto 1+\min D_n$ of $M$, which suffices. $\blacksquare$
