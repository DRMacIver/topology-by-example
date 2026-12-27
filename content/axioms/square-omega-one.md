---
name: 'Square on $\omega_2$ without the closure requirement'
abbreviation: 'Closure-free square on $\omega_2$'
negation: 'Closure-free square on $\omega_2$ fails'
consistency: 'Consistent relative to ZFC, since Jensen’s principle $\square_{\omega_1}$ holds in the constructible universe.'
lean: TopologyByExample.SquareSequence.SquareOmegaOne
references:
  - source: hayut-lambie-hanson-2017-square
    locator: 'arXiv version 2, p. 2, Definition 1.1, Remark 1.2 and Theorem 1.3'
    note: 'consistency of Jensen’s principle, with clubs of order type at most $\omega_1$, in the constructible universe'
  - source: godel-1940
    locator: 'the constructible universe'
    note: 'consistency of constructibility relative to ZFC'
---
## Statement

The **square principle on $\omega_2$** states that there are sets
$C_\beta\subseteq\beta$ for $\beta<\omega_2$ with the following
properties. Such a family is called a *square sequence*.

* For every $\xi<\beta$ some $c\in C_\beta$ satisfies $\xi\le c$.
* For each $c\in C_\beta$ the set $C_\beta\cap c$ is countable.
* If $\alpha<\beta$ and $C_\beta$ meets every interval
  $(\xi,\alpha)$ with $\xi<\alpha$, then $C_\alpha=C_\beta\cap\alpha$.

Equivalently, Jensen's principle $\square_{\omega_1}$ holds, in which
each $C_\beta$ is also closed in $\beta$ and has order type at most
$\omega_1$. Such sets have countable proper initial segments.
Conversely, add to each $C_\beta$ its accumulation points below $\beta$.
The new sets are closed. Their proper initial segments are still
countable, since the closure of a countable set of ordinals is countable,
so their order types are at most $\omega_1$. No new accumulation points
arise, so the last condition is preserved.
