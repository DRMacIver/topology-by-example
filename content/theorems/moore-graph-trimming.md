---
name: 'Trimming local bases using countable expansions'
kind: general
concerns:
  properties: [first-countable, collectionwise-hausdorff]
status: lean
lean: TopologyByExample.MooreGraphs.LocalBases.exists_of_countable
references:
  - source: laberge-landver-1994-reflection
    locator: 'arXiv version 1, proof of Theorem 2, pp. 3–4, Facts 1 and 2'
---
## Statement

Let $D$ be a subset of a first countable space $X$. Suppose
each countable subset of $D$ has a
[disjoint expansion](../families/moore-graphs/results/expansions.md)
in $X$. At each $x\in D$ one can take a decreasing open local
basis $(U(x,n))_{n\in\mathbb N}$ with $\overline{U(x,0)}$
missing $D\setminus\{x\}$.

## Proof

Start with any decreasing open local bases. If none of the
terms at $x$ has the required closure, take
$y_n\in\overline{U(x,n)}\cap(D\setminus\{x\})$ for every $n$.
Expand $\{x\}\cup\{y_n:n\in\mathbb N\}$ by disjoint open sets.
The one at $x$ contains some $U(x,n)$, so it meets the one at
$y_n$, a contradiction. At each $x$ start its basis at a term
with the required closure. $\blacksquare$
