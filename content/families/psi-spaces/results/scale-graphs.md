---
name: 'Partitioners for the graphs of a bounding scale'
order: 12
when: [scale-graphs]
status: lean
lean: TopologyByExample.PsiPartitions.Data.scaleGraphs_profile
---
## Statement

Suppose the traces are the graphs of a
[$\mathfrak b$-scale](../../../theorems/bounding-scales.md).
Then $|I|=\mathfrak b$ and every countable subset of $I$ has
a partitioner.

## Proof

Index the graphs by the corresponding functions
$(f_\alpha)_{\alpha<\mathfrak b}$. Distinct indices give distinct
graphs, since $f_\alpha(n)<f_\beta(n)$ for all sufficiently large
$n$ whenever $\alpha<\beta$. This gives the cardinality.

The empty set has the empty partitioner. Enumerate a nonempty
countable set of indices as $(\alpha_j)_{j\in\mathbb N}$, allowing
repetitions. Take $\gamma<\mathfrak b$ strictly above all these
indices. Otherwise they would be cofinal and a common eventual
bound for the countably many $f_{\alpha_j}$ would bound the
whole scale.

For each $\beta<\gamma$ outside the enumeration choose a function
$k_\beta$ such that
$$
n\ge k_\beta(j)\implies f_\beta(n)\ne f_{\alpha_j}(n).
$$
There are fewer than $\mathfrak b$ such functions. Let $g$ bound
them all eventually. Use the set of pairs
$$
Z=\{(n,f_{\alpha_j}(n)):j\in\mathbb N,\ n\ge g(j),\
 f_{\alpha_j}(n)< f_\gamma(n)\}.
$$
Every listed graph lies almost entirely in $Z$. Every graph
indexed at or above $\gamma$ meets $Z$ in a finite set by the
last inequality. For a remaining $\beta<\gamma$, all sufficiently
large $j$ satisfy $k_\beta(j)\le g(j)$, so contribute no point
on the graph of $f_\beta$. The finitely many earlier $j$ each
contribute only finitely many such points. $\blacksquare$
