---
name: Open covers of graphs admit uniform vertical refinements on disjoint strips with dense union on the base
kind: general
concerns: {properties: [baire, p-space, second-countable]}
status: lean
lean: TopologyByExample.ColourGraph.GraphMap.uniform_strips
---
## Statement

Let $D$ be a Baire P-space and $Y$ second countable. For a graph
$X\subseteq D\times Y$ and an open cover $\mathcal U$ of $X$ there
is a disjoint family of open subsets of $D$ with dense union having
the following property. On each member $H$ there are open sets
$V$ in $Y$ covering all colours that occur over $H$, such that
each trace $X\cap(H\times V)$ lies in a member of $\mathcal U$.

## Proof

Fix a countable base $(K_n)$ for $Y$. Let $T_n$ be the union of
all open sets $L\subseteq D$ for which $X\cap(L\times K_n)$
lies in some member of the cover. In any nonempty horizontal open
set choose $d$ off all the boundaries of the $T_n$ by Baire.
For each $n$ with $d\in T_n$ choose a witnessing $L$ containing $d$.
For the other $n$ take $D\setminus\overline{T_n}$. Intersect all
these sets and the original open set, giving an open neighbourhood
$H$ of $d$ by the P-space property.

Each graph point over $H$ belongs to some basic rectangle refining
the cover. Its vertical term $K_n$ has $T_n$ meeting $H$, hence
$d\in T_n$. Our chosen witness therefore shows that $K_n$ works
across the whole strip. This gives the required refinement inside
any nonempty horizontal open set. A maximal disjoint family of
such strips has dense union. $\blacksquare$
