---
name: 'Recording a family of local bases by finite matrices'
kind: general
concerns:
  properties: [first-countable, collectionwise-hausdorff]
status: lean
lean: TopologyByExample.MooreGraphs.LocalBases.separated_iff
references:
  - source: laberge-landver-1994-reflection
    locator: 'arXiv version 1, Theorem 2, pp. 3–4'
---
## Statement

Let $D\subseteq X$ and choose decreasing open local bases
$U(x,n)$, $n\in\mathbb N$, at $x\in D$ such that
$\overline{U(x,0)}\cap D=\{x\}$. For $x\ne y$ record
$$
A(x,y)=\{(i,j):U(x,i)\cap U(y,j)\ne\varnothing\}.
$$
Put $A(x,x)=\varnothing$. In the resulting
[graph](../families/moore-graphs/index.md), a cutoff separates
$S\subseteq D$ if and only if $S$ admits a disjoint expansion in $X$.

## Proof

The matrices are finite. For $x\ne y$ some $U(y,j_0)$ misses
$U(x,0)$ and some $U(x,i_0)$ misses $U(y,0)$, so all recorded
pairs have $i<i_0$ and $j<j_0$.

*Sufficiency.* Inside disjoint open neighbourhoods of the
members of $S$ choose basic neighbourhoods $U(x,f(x))$.
Their indices give a cutoff on $S$, extended by zero elsewhere.
Since the bases decrease, no recorded pair on $S$ can reach
both cutoffs.

*Necessity.* Given a separating cutoff $f$, use $U(x,f(x))$
for $x\in S$. Any intersection for distinct $x,y$ would
record the forbidden pair $(f(x),f(y))$. $\blacksquare$
