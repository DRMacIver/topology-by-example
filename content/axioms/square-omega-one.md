---
name: 'Square on $\omega_2$ without the closure requirement'
abbreviation: '$\square_{\omega_1}$ (closure-free)'
negation: 'Closure-free $\square_{\omega_1}$ fails'
consistency: 'Consistent relative to ZFC, since the stronger form with closed sets holds in the constructible universe.'
lean: TopologyByExample.SquareSequence.SquareOmegaOne
references:
  - source: hayut-lambie-hanson-2017-square
    locator: 'arXiv version 2, p. 2, Definition 1.1, Remark 1.2 and Theorem 1.3'
    note: 'consistency of the stronger principle with clubs of order type at most $\omega_1$ in the constructible universe'
  - source: godel-1940
    locator: 'the constructible universe'
    note: 'consistency of constructibility relative to ZFC'
---
## Statement

There are sets $C_\beta\subseteq\beta$ for $\beta<\omega_2$ with the
following properties.

* For every $\xi<\beta$ some $c\in C_\beta$ satisfies $\xi\le c$.
* For each $c\in C_\beta$ the set $C_\beta\cap c$ is countable.
* If $\alpha<\beta$ and $C_\beta$ meets every interval
  $(\xi,\alpha)$ with $\xi<\alpha$, then $C_\alpha=C_\beta\cap\alpha$.

Jensen's square principle $\square_{\omega_1}$ supplies such a sequence
with each $C_\beta$ closed in $\beta$ and of order type at most $\omega_1$.
In particular its proper initial segments are countable.
