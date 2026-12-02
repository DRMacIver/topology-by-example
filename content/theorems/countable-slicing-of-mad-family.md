---
name: A countable labelling of a maximal almost-disjoint family
kind: general
status: lean
lean: TopologyByExample.MADSlicing.exists_globally_sliced_family
references:
  - {source: van-douwen-1993-anti-hausdorff, locator: 'Lemmas 7.2–7.5, pp. 153–155'}
---
## Statement

There are an infinite maximal almost-disjoint family $\mathcal A$ of infinite
subsets of $\mathbb N$ and a map $L:\mathcal A\to\mathbb N$ with the following
property. Whenever infinitely many members of $\mathcal A$ meet $S$ infinitely,
then, for every $n\in\mathbb N$, infinitely many such members have label $n$.

## Proof

For a family $\mathcal A$, write
$$\operatorname{supp}_{\mathcal A}(S)=
  \{A\in\mathcal A:|A\cap S|=\aleph_0\}.$$
Call $S$ *positive* when this support is infinite. Positivity is preserved by
enlarging a set and by changing finitely many points. Removing finitely many
members of an almost-disjoint family from a positive set also preserves
positivity: every other supported member loses only finitely many points.

*Positive pseudointersections.* Start with an
[infinite maximal almost-disjoint family](infinite-maximal-almost-disjoint-family.md)
$\mathcal A$. Suppose $Q_0\supseteq Q_1\supseteq\cdots$ are positive, and put
$\mathcal F=\bigcap_n\operatorname{supp}_{\mathcal A}(Q_n)$.
This family is infinite. Otherwise each
$T_n=Q_n\setminus\bigcup\mathcal F$ is infinite. Choose an infinite set $P$
almost contained in every $T_n$ by choosing its $n$th point in $T_n$ beyond
the earlier chosen points. Maximality gives $A\in\mathcal A$ meeting $P$
infinitely. Then $A\in\mathcal F$, but $P$ is almost contained in $T_0$,
which avoids $A$, a contradiction.

Choose distinct $A_k\in\mathcal F$. For every $n$ and $k\le n$, choose
$a_{n,k}\in A_k\cap Q_n$ with $a_{n,k}>n$, and let
$P=\{a_{n,k}:k\le n\}$. Only the finitely many choices with $n<m$ can
lie outside $Q_m$. For each $k$, the values $a_{n,k}$ are unbounded as
$n\ge k$ varies, so $A_k\cap P$ is infinite. Thus $P$ is positive and
almost contained in every $Q_m$.

*A splitting step.* Say that $\mathcal B\subseteq\mathcal A$ *captures*
a positive set $S$ if every positive subset of $S$ has infinite support
in $\mathcal B$. Suppose $\mathcal B$ captures the positive set $S$.
We claim that some coordinate $n$ and some positive
$T\subseteq S$ make both
$$\mathcal B_0=\{A\in\mathcal B:n\notin A\},\qquad
  \mathcal B_1=\{A\in\mathcal B:n\in A\}$$
capture $T$.

Suppose no such choice exists. Starting with $S$, at coordinate $n$ choose
a positive subset on which one of the two families fails to capture.
There is a further positive subset supported by only finitely many members
of that family. Remove those finitely many members. The resulting positive
set has no infinite intersection with any member of the selected family.
This gives a decreasing positive sequence. Its positive pseudointersection
$P$ can be intersected with $S$ while remaining positive. Because
$\mathcal B$ captures $S$, two distinct members $A,C\in\mathcal B$ meet
$P$ infinitely. They differ at some coordinate $n$. One belongs to the
family eliminated at step $n$, contradicting the fact that $P$ is almost
contained in that step's set. This proves the claim.

*Countably many labels.* Starting with $\mathcal B=\mathcal A$ and
$S=\mathbb N$, repeat the splitting step. Keep one part for the next step
and set the other part aside as $\mathcal C_n$. This produces disjoint
families $\mathcal C_n$ and decreasing positive underlying sets $S_n$,
with $\mathcal C_n$ capturing $S_{n+1}$.
Take a positive pseudointersection $Y$ of the $S_n$.
Each $\mathcal C_n$ captures $Y$: for positive $T\subseteq Y$, the set
$T\cap S_{n+1}$ differs from $T$ by finitely many points and is positive.
Assign label $n$ to every member of $\mathcal C_n$, and label $0$ to
any remaining member. Every positive subset of $Y$ then has infinitely
many supported members of each label.

Finally restrict the family to $Y$, retaining exactly those intersections
$A\cap Y$ that are infinite. Distinct retained members remain distinct,
since otherwise two members of the original almost-disjoint family would
meet infinitely. The restricted family is maximal: an infinite subset
of $Y$ meets an original member infinitely and hence meets a retained
member infinitely. Positivity and the labels are preserved. Enumerating
the infinite set $Y$ by $\mathbb N$ gives the required family and labelling
on $\mathbb N$. $\blacksquare$
