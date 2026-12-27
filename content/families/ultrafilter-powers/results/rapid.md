---
name: 'Two formulations of rapidity'
order: 8
status: lean
lean: TopologyByExample.Canjar.rapid_iff
references:
  - source: flaskova-2012-rapid
    locator: '§1, p. 1'
    note: 'Definition by eventual domination.'
---
## Statement

A free ultrafilter $p$ is rapid if and only if for every
$g:\mathbb N\to\mathbb N$ some strictly increasing $f$ with range in
$p$ satisfies $f(n)>g(n)$ for all $n$.

## Proof

*Pointwise bounds imply rapidity.* Strict domination everywhere
implies eventual domination.

*Rapidity gives pointwise bounds.* Choose such an enumeration $f$
eventually dominating $n\mapsto g(n)+1$. Fix $N$ beyond which that
bound holds. Choose $a$ larger than all $g(n)$ for $n<N$.
Then $f(n+a)\ge n+a>g(n)$ for $n<N$. For $n\ge N$ one has
$f(n+a)\ge f(n)>g(n)$. Dropping the first $a$ terms still gives the
enumeration of a member of $p$, since $p$ is free. $\blacksquare$
