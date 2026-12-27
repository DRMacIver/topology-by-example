---
name: 'A base from cofinal deletions'
order: 22
status: lean
lean: TopologyByExample.ThinDeletion.weight_upper
when: [second-countable]
---
## Statement

Let $X$ have a countable base and size at most $\mathfrak c$.
If a family $\mathcal F$ of at most $\mathfrak c$ allowed deletions
contains a superset of every allowed deletion, the weight of
$X_\kappa$ is at most $\mathfrak c$.

## Proof

For an original basic open $U$, $F\in\mathcal F$ and $x\in X$,
take
$$
  U\setminus(F\setminus\{x\}).
$$
These sets are refined open. Given a basic neighbourhood
$V\setminus N$ of $x$, take $x\in U\subseteq V$ and $F\supseteq N$.
Putting the centre back gives a neighbourhood contained in the
given one. There are at most $\mathfrak c$ choices. $\blacksquare$
