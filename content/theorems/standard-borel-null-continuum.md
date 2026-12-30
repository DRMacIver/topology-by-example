---
name: 'Continuum-sized null sets in standard Borel spaces'
kind: general
concerns:
  properties: [cardinality-c]
status: lean
lean: TopologyByExample.MeasureInterval.large_null
---
## Statement

Let $\mu$ be a countable sum of finite measures on a standard
Borel space $T$, that is, a measurable space isomorphic to a Borel
subset of a Polish space. Every uncountable Borel set $A\subseteq T$
contains a Borel set $N$ of cardinality $\mathfrak c$ with $\mu(N)=0$.

## Proof

The Borel isomorphism theorem gives a Borel isomorphism
$f:\mathbb R^2\to A$ since both are uncountable standard Borel
spaces. The images $f[\{t\}\times\mathbb R]$ are pairwise disjoint
Borel sets, each of cardinality $\mathfrak c$. For a finite
measure, only finitely many of them can have measure at least
$1/n$ for each positive integer $n$. Thus for each finite summand
of $\mu$ only countably many have positive measure. The countable
union of these exceptional sets of indices leaves some $t$ for
which the image has measure zero. $\blacksquare$
