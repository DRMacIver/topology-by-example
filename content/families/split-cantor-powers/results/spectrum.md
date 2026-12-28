---
name: 'Weights below the bounding number'
status: lean
lean: TopologyByExample.SplitPower.exists_weight
order: 5
references:
  - source: hernandez-hrusak-van-mill-2014-lambda
    locator: 'Corollary 5.6, p. 169'
    note: 'The factor of prescribed weight. Here the weight is also computed for each countable power.'
---
## Statement

For every uncountable cardinal $\kappa$ below the
[bounding number](../../../axioms/bounding-number-aleph-one.md)
$\mathfrak b$ one can choose $Y$ so that every nonempty
countable power of $A(Y)$ has weight $\kappa$.

## Proof

*The $\lambda^\prime$ property.* Suppose $|Y|<\mathfrak b$.
For a countable $D\subseteq C$ there is nothing to prove when
$D$ is empty. Otherwise list its elements as $d_n$, with
repetitions if necessary. For $y\in Y\setminus D$ let $f_y(n)$
be the first digit at which $y$ differs from $d_n$.
Choose $g:\mathbb N\to\mathbb N$ eventually dominating every
$f_y$, using the bound on $|Y|$.

For each $k$ let $F_k$ consist of those $z$ differing from
$d_n$ at some position at most $\max(k,g(n))$ for every $n$.
Each individual condition is clopen, so $F_k$ is closed.
It misses $D$. Each $y\in Y\setminus D$ belongs to some $F_k$
by taking $k$ large enough to cover the finitely many exceptions
to $f_y(n)\leq g(n)$.

*Prescribing the weight.* Since $\kappa<\mathfrak b\leq\mathfrak c$,
choose $\kappa$ distinct binary sequences. Insert the digits
$1,0$ after each original digit and saturate the resulting set.
Each class is countable, so the cardinality remains $\kappa$.
The first part gives the $\lambda^\prime$ property, and every
member still has infinitely many zeros and ones. Apply the
[weight calculation](weight.md). $\blacksquare$
