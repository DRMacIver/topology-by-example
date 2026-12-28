---
name: 'Countably many exceptions in the product topology'
order: 18
when: [rich]
status: lean
lean: TopologyByExample.FibrePatches.System.Rich.exception_pairs
---
## Statement

If $F_n$ are closed in $X$ and $\bigcap_n F_n=\varnothing$,
the intersection of their closures in the product topology of
$C\times Y$ is countable.

## Proof

Otherwise, for some $y$ uncountably many points $(a,y)$ lie in
all the product closures. Fix a sequence $j(n)$ taking every
natural value infinitely often, and use
$$
A_n=F_{j(n)}\cap q^{-1}(U_n(y)).
$$
For each such $a$, every cylinder about $a$ meets $p[A_n]$.
Thus [selection near $y$](selection.md) gives a convergent sequence
of choices in $X$. Its limit lies in every $F_j$, since each
closed set supplies terms arbitrarily far along the sequence.
This contradicts the empty intersection. $\blacksquare$
