---
value: true
status: lean
lean: TopologyByExample.LabelledCylinders.feeblyCompactSpace
---
Let $(U_n)_{n\in\mathbb N}$ be nonempty open sets. Choose words $d_n\in U_n$
using the [density of the product](results/dense-product.md). Fix a free
[ultrafilter](../../glossary/filter-and-ultrafilter.md) on $\mathbb N$.
Call its members *large*. They are infinite, closed under finite intersections,
and whenever a finite union is large one of its terms is large.

*Clustering at a word.* Suppose that for each coordinate $i$ there is a
letter $x(i)$ such that $d_n(i)=x(i)$ for a large set of indices $n$.
Then for each $m$ the set of indices with $d_n\in[x]_m$ is large.
Every neighbourhood of $x$ therefore meets infinitely many $U_n$.

*Clustering at an added point.* Otherwise take the least coordinate $k$
where no such letter exists. On a large set of indices the words $d_n$
agree before $k$. Infinitely many distinct letters occur there at $k$,
since otherwise one letter would occur on a large set. Choose distinct
indices $n_j$ from this set so that $d_{n_j}(k)$ are pairwise distinct.

Choose $m_j>k$ so that the enlarged cylinder of length $m_j$ about $d_{n_j}$
lies in $U_{n_j}$. These data form a row $r$. Its labelled cells still
satisfy $C_{r,j}\subseteq U_{n_j}$. There is an
[$s\in M$ whose every tail meets every tail of $r$](results/tails.md).
Consequently every neighbourhood of $p_s$ meets $C_{r,j}$ for arbitrarily
large $j$. It meets infinitely many $U_n$ because the indices $n_j$ are
distinct. $\blacksquare$

Together with [first countability](point-countable-base.md) this gives
[selective sequential pseudocompactness](../../theorems/first-countable-feebly-compact-imply-selectively-sequentially-pseudocompact.md).
