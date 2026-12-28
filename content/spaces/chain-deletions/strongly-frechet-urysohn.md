---
value: true
status: lean
lean: TopologyByExample.ChainDeletion.strong
---
Only $\infty$ needs consideration. Let $A_n$ decrease with $\infty$
in every $\overline{A_n}$. If all the sets contain $\infty$, choose
it each time. Otherwise the sets $A_n$ and the neighbourhoods of
$\infty$ generate a proper filter containing $T$. Extend it to an
ultrafilter $\mathcal U$.

For each node $t$, let $\uparrow t$ be the set of nodes extending $t$,
including $t$. Put
$$
B=\{t:\uparrow t\in\mathcal U\}.
$$
Two nodes in $B$ have a common extension, since their upper cones
meet. They are therefore comparable. Thus $B$ is a chain and its
complement belongs to $\mathcal U$.

Choose $t_n\in A_n\cap T$ outside $B$, incomparable with all earlier
choices. All these requirements belong to $\mathcal U$. Indeed for
each earlier $t_i$ the upper cone is avoided because $t_i\notin B$,
and the lower cone is avoided because it is a chain. Each chain meets
the resulting sequence at most once, so $t_n\to\infty$. $\blacksquare$
