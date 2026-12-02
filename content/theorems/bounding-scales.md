---
name: Unbounded increasing scales
kind: general
status: lean
lean: TopologyByExample.CardinalCharacteristics.exists_bounding_scale
references:
- source: tsaban-2017-selection
  locator: Definition 2.8 and Lemma 2.9
---
## Statement

A *$\mathfrak b$-scale* is a family $(f_\alpha)_{\alpha<\mathfrak b}$ of strictly increasing functions $\mathbb N\to\mathbb N$ which is unbounded for [eventual domination](bounding-dominating-splitting-numbers.md), with
$$
\alpha<\beta\quad\Longrightarrow\quad
f_\alpha(n)<f_\beta(n)\text{ for all sufficiently large }n.
$$
There exists a $\mathfrak b$-scale.

## Proof

Choose an unbounded family $(u_\alpha)_{\alpha<\mathfrak b}$ of size $\mathfrak b$.
Suppose $f_\xi$ has been chosen for $\xi<\alpha$.
There are fewer than $\mathfrak b$ earlier functions, so they have a common eventual bound $g_\alpha$.
Choose a strictly increasing $f_\alpha$ with
$f_\alpha(n)>g_\alpha(n)$ and $f_\alpha(n)\geq u_\alpha(n)$ for every $n$.
Such a function is obtained recursively by also making its next value exceed its previous value.

This recursion gives the required strict eventual increase.
A common eventual bound for all $f_\alpha$ would also bound every $u_\alpha$, contradicting the choice of that family. $\blacksquare$
