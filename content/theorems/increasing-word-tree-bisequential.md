---
name: Bisequentiality of the tree of increasing words
kind: general
concerns:
  spaces: [increasing-word-tree]
  properties: [alpha-3, frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.Tree.bisequential
---
## Statement

The [tree of increasing words](../spaces/increasing-word-tree/index.md)
is [bisequential](bisequential-frechet-urysohn.md).

## Proof

Let an ultrafilter $\mathcal U$ converge to $r$. If $\{r\}\in\mathcal U$,
use this singleton at every step. Otherwise $r$ must be the empty word.
The ultrafilter decides each coordinate, giving
$$
 x=\{j:\{d:j\in d\}\in\mathcal U\}.
$$
Let $B_n$ consist of the words $d$ which agree with $x$ below $n$,
contain some $k\ge n$ and do not lie on the branch $B_x$ of initial
segments of $x$. These sets decrease. Each belongs to $\mathcal U$.
Agreement uses finitely many coordinate decisions. The other tests
exclude the finitely many subsets of $\{0,\ldots,n-1\}$ and the
branch $B_x$. In each case the complement together with the root is
a root neighbourhood by definition, and $\mathcal U$ omits the root
singleton.

If a root neighbourhood contained no $B_n$, take $d_n\in B_n$
outside it for each $n$. Their range is infinite because their entries
are unbounded. It misses $B_x$. For $y\ne x$, choose a coordinate $j$
where they disagree. If $n>j$, then $d_n$ agrees with $x$ at $j$ and
has a larger entry, so it cannot be an initial segment of $y$.
The range therefore meets each branch finitely and
[converges to the root](../spaces/increasing-word-tree/results/convergence.md),
a contradiction. $\blacksquare$

In particular the tree has the [Ramsey property](bisequential-ramsey.md).
