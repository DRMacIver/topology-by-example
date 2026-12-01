---
name: Selectivity and finite partition properties
kind: general
status: lean
lean: TopologyByExample.UltrafilterProperties.isSelective_iff_finiteRamsey
references:
- source: blass-rupprecht-ultrafilters
  locator: Definition 27 and Theorem 28, pp. 14–15
concerns:
  spaces: [stone-cech-remainder]
---
## Statement

An ultrafilter $\mathcal U$ on $\mathbb N$ is *selective* if, for every function
$f:\mathbb N\to\mathbb N$, some $H\in\mathcal U$ makes $f|_H$ constant or
injective.

This is equivalent to the following partition property: for every nonnegative
integer $k$ and every finite colouring of the finite subsets of $\mathbb N$,
there is $H\in\mathcal U$ such that all $k$-element subsets of $H$ have the
same colour.

## Proof

First suppose $\mathcal U$ is selective. For any sequence $A_n\in\mathcal U$,
there is $H\in\mathcal U$ with every $H\setminus A_n$ finite. If the intersection
of the $A_n$ belongs to $\mathcal U$, use it. Otherwise apply selectivity to the
first index at which a point leaves the sequence. A constant value is impossible
on an ultrafilter member after removing the intersection. Injectivity makes
each set of exceptions finite.

For a free selective ultrafilter and any function $t:\mathbb N\to\mathbb N$,
one can also choose $K\in\mathcal U$ such that $n<m$ in $K$ implies $t(n)<m$.
Partition the naturals into finite intervals whose endpoints grow beyond all
earlier prescribed bounds. Selectivity gives at most one chosen point per
interval. Restricting to even or odd intervals leaves a gap between successive
occupied intervals, giving the required inequality.

Apply this spacing property to bounds for the finite sets $H\setminus A_n$.
The resulting member $D$ satisfies
$$n<m,\quad n,m\in D\quad\Longrightarrow\quad m\in A_n.$$
For a principal ultrafilter its singleton member has this property directly.

Induct on $k$. For each possible least element $a$, apply the induction
hypothesis to the colouring obtained by adjoining $a$. An ultrafilter member
makes the resulting colour independent of $a$. Diagonal selection then ensures
that every later element lies in the homogeneous set chosen for the least
element. This proves the partition property for $k+1$.

Conversely, colour a pair according to whether its two elements have equal
$f$-values. A homogeneous member makes $f$ constant or injective.
$\blacksquare$
