---
name: 'Weight with a first countable trace'
order: 21
status: lean
lean: TopologyByExample.RankedTrace.weight_upper
when: [first-countable]
---
## Statement

If $X$ is first countable, the weight of $L(r)$ is at most $\mathfrak c$.

## Proof

Fix $p\in L(r)$. For each motion $g$ with $p\notin g[K]$, the whole
copy can be deleted. If $p=j_g(x)$, use a countable open local base
at $x$ in $X$. The images under $j_g$ of the complements of its
members suffice for all deletions from this copy avoiding $p$.
Indeed a closed $F$ missing $x$ lies in one of these complements.

Each motion is determined by its values on the rationals, so there
are at most $\mathfrak c$ motions. A countable ordinary local base
at $p$, together with the finite lists of choices just described,
therefore gives a local base of size at most $\mathfrak c$. Unite
these bases over the $\mathfrak c$ points. $\blacksquare$
