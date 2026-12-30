---
name: 'Finite powers of filter trees of cocountable sets are strategically Rothberger'
kind: general
concerns: {properties: [strategically-rothberger, lindelof]}
status: lean
lean: TopologyByExample.FilterTree.strategic_power
---
## Statement

If each member of a filter $\mathcal F$ on $I$ has countable
complement, then each finite power of its
[filter tree](filter-tree-monotonically-normal.md) is
[strategically Rothberger](../properties/strategically-rothberger.md).

## Proof

Let $P=I\cup\{*\}$ with the letters isolated and neighbourhoods
of $*$ omitting at most countably many letters. Map $P^n$ to the
tree by reading letters in order until the first $*$ or the end
of the tuple. The image consists of all words of length at most $n$.

The map is continuous. At a tuple without $*$ simply fix the tuple.
Otherwise, fix all letters preceding the first $*$. For a star
$B(s,A)$ at the corresponding word $s$, restrict the coordinate of
the first $*$ to $\{*\}\cup A$. This is a neighbourhood by the
hypothesis, and the word obtained either stops at $s$ or continues
inside the star.

Taking $d$ copies of this map exhibits the $d$th power of the tree
as a countable union of images of $P^{nd}$, since a finite tuple
has a common bound on word lengths. These products admit
[Rothberger strategies](strategic-rothberger-cocountable-finite-products.md).
Partition the innings into infinitely many infinite subsequences,
one for each bound $n$. On the corresponding subsequence pull each
cover back to $P^{nd}$, follow the strategy there and choose a
cover member giving the selected preimage. Each image is covered
on its assigned subsequence. $\blacksquare$
