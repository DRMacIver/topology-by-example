---
name: The bounding, dominating and splitting numbers
kind: general
status: lean
lean: TopologyByExample.CardinalCharacteristics.bounding_dominating_splitting_bounds
references:
- source: tsaban-2011-selection-survey
  locator: §1, pp. 1–5
- source: bardyla-nyikos-zdomskyy-2025
  locator: §2, cardinal characteristics
---
## Statement

For $f,g\in\mathbb N^{\mathbb N}$, write $f\leq^*g$ if $f(n)\leq g(n)$ for all but finitely many $n$.
A family of functions is *bounded* if it has a common upper bound for $\leq^*$, and *unbounded* otherwise.
It is *dominating* if every function is $\leq^*$ some member.
The *bounding number* $\mathfrak b$ is the least size of an unbounded family, and the *dominating number* $\mathfrak d$ is the least size of a dominating family.

A set $S\subseteq\mathbb N$ *splits* an infinite set $A\subseteq\mathbb N$ if both $A\cap S$ and $A\setminus S$ are infinite.
A *splitting family* contains a set splitting each infinite $A\subseteq\mathbb N$.
The *splitting number* $\mathfrak s$ is the least size of such a family.
With $\mathfrak c=2^{\aleph_0}$,
$$
\aleph_1\leq\mathfrak b\leq\mathfrak d\leq\mathfrak c,
\qquad \aleph_1\leq\mathfrak s\leq\mathfrak c.
$$

## Proof

The family of all natural-valued functions is unbounded and dominating.
Every infinite subset of $\mathbb N$ can be divided into two infinite sets, so the family of all subsets is splitting.
Thus all three minima exist and are attained.

For a countable family $\{f_i:i\in\mathbb N\}$, the function
$g(n)=\max_{i\leq n}f_i(n)$ eventually bounds each $f_i$.
A finite nonempty family can be enumerated with repetitions, and the empty family is bounded by the zero function.
Hence $\aleph_1\leq\mathfrak b$.
A dominating family cannot have a common eventual bound $g$, since it has a member eventually above $g+1$.
This gives $\mathfrak b\leq\mathfrak d$; the cardinality of $\mathbb N^{\mathbb N}$ gives $\mathfrak d\leq\mathfrak c$.

Given a sequence $S_0,S_1,\ldots$ of subsets of $\mathbb N$, recursively choose decreasing infinite sets $A_n$ so that $A_n$ lies either in $S_n$ or in its complement, and also in all earlier chosen sides.
Choose distinct increasing $a_n\in A_n$.
For each $i$, all but finitely many $a_n$ lie on the chosen side of $S_i$.
Thus no $S_i$ splits $\{a_n:n\in\mathbb N\}$, proving $\aleph_1\leq\mathfrak s$.
The family of all subsets of $\mathbb N$ gives the upper bound. $\blacksquare$
