---
name: Groupable ω-subcovers of k-Rothberger spaces in the Miller model
kind: implication
hypotheses: [k-rothberger]
conclusion: omega-choose-groupable
axioms: [miller-principles]
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaChooseGroupable.of_kRothberger
---
## Statement

Under the [Miller principles](../axioms/miller-principles.md), every
[$k$-Rothberger](../properties/k-rothberger.md) space has the
[groupable ω-subcover property](../properties/omega-choose-groupable.md).

## Proof

Let $X$ be $k$-Rothberger and suppose some $\omega$-cover has no
groupable $\omega$-subcover. Applying the selection property to constant
sequences gives $k$-Lindelöfness, hence
[$\omega$-Lindelöfness](k-lindelof-implies-omega-lindelof.md).
Enumerate a countable $\omega$-subcover without repetitions as $(U_i)_i$.
Write $S_F=\{i:F\subseteq U_i\}$ for each finite $F\subseteq X$.

*Cut points.* For every function $g:\mathbb N\to\mathbb N$, some $S_F$
misses $[n,g(n)]$ for arbitrarily large $n$. Otherwise we get the required
grouping by taking successive blocks from $n$ through $\max\{n,g(n)\}$,
starting the next block immediately afterwards.

Take a reaping family $\mathcal B$ of size at most $\aleph_1$.
For $b\in\mathcal B$ let $t_b(n)$ be the first member of $b$ strictly above
$n$. Consider the family $\mathcal A_b$ of sets $A$ such that, for some
finite $F$, the set $S_F$ misses $[m,t_b(m)]$ for every $m\in A$.
For each $f:\mathbb N\to\mathbb N$, apply the preceding observation to
$g(n)=\max_{m\le f(n)}t_b(m)$. The set of all $m$ for which this $S_F$
misses $[m,t_b(m)]$ contains $[n,f(n)]$ for arbitrarily large $n$.

Grouping therefore gives an infinite $C$ almost contained in some member
of each $\mathcal A_b$. For each $b$, there is a finite $F_b$ such that
whenever $p\in C$ is sufficiently large, any interval $[p,q)$ meeting
$S_{F_b}$ also meets $b$.

*Two colours.* We construct disjoint red and blue intervals starting in
$C$ so that every $S_F$ meets arbitrarily late intervals of each colour.
This is impossible. Some $b\in\mathcal B$ lies entirely in the union of
the red intervals or misses that union, contradicting the conclusion
for $F_b$.

Choose $d$ such that no finite interval $[p,q)$ with $p\ge d$ meets
every $S_F$ for $|F|\le p$. Otherwise for each $d$ we could choose such a
successful interval with $p\ge d$ and set $g(d)=q$, contradicting the
first observation.

At each turn choose $p\in C$ at least $d$ and beyond the indices already
used. Offer those open sets $W$ for which there are $q\in C$ and $r$ with
$p<q<r$ such that for each $F\subseteq W$ of size at most $p$, both
$[p,q)$ and $[q,r)$ meet $S_F$. These sets are proper by the choice of $d$.

They form a $k$-cover. Indeed, deleting any finite initial segment leaves
an $\omega$-cover. For a compact $K$ apply the
[finite selection argument near compact sets](k-menger-implies-omega-menger.md)
to the tail starting at $p$ with size bound $p$. It gives an open
neighbourhood of $K$ and finitely many indices catching every such $F$
in this neighbourhood. Choose $q\in C$ above these indices and repeat
with the tail starting at $q$. Take the intersection of the two
neighbourhoods and choose $r$ above the second finite set of indices.

Fix witnesses $q,r$ for each offer and colour the two intervals of
the chosen member red and blue respectively. By
[adaptive selection](adaptive-target-cover-selection.md), there is a play
whose chosen sets form a $k$-cover. We may thin each offer to a countable
$k$-cover before playing. Every finite $F$ lies in arbitrarily late chosen
sets, since we can enlarge $F$ by one point missed by each of finitely
many earlier choices. Eventually $p\ge |F|$, so $S_F$ meets arbitrarily
late intervals of each colour, giving the contradiction. $\blacksquare$
