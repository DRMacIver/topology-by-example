---
name: Tightness
status: lean
lean: TopologyByExample.KojmanShelah.tightness_eq
---
## Statement

The tightness of $X$ is $\aleph_\omega$.

## Proof

For $k\in S$ take a point $x\in X$ with $x(k)=\omega_k$.
Such a point is obtained by changing one coordinate of any member of $X$.
Put $A_k=\{y\in X:y(k)<\omega_k\}$. Every basic box $(a,x]$ meets $A_k$.
Indeed, replace $x(k)$ by $a(k)+\omega_1$. This is below $\omega_k$
because $k\ge 2$, and has cofinality $\aleph_1$. A subset of $A_k$ of
size less than $\aleph_k$ has bounded $k$th coordinates by regularity.
A box at $x$ with this bound as its $k$th lower endpoint misses the subset.
Thus tightness is at least $\aleph_k$ for all $k\in S$.

For the reverse inequality take $x\in\overline A$. Each of the finitely
many cofinalities $\kappa$ occurring at $x$ is regular uncountable and
below $\aleph_\omega$. Choose an increasing cofinal sequence at each coordinate,
indexed by its cofinality. For any lower bound $a$ of a basic box at $x$,
one index for each $\kappa$ suffices to exceed $a$ at every coordinate
of cofinality $\kappa$, since there are only countably many coordinates.
There are at most $\aleph_\omega$ tuples of indices. Choose one point
of $A$ in the box for each tuple. Their closure contains $x$. $\blacksquare$
