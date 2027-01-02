---
name: 'Finite deletions turn finite intersections into missed rows'
kind: general
concerns:
  properties: [countable, partial-transversal-dichotomy]
  spaces: [baire-space]
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.Bipolar.cofinite_thinning
---
## Statement

Let $X$ be countable and let $\mathcal I\subseteq 2^X$ equal its
[double orthogonal](transversal-orthogonal-ideal.md). Suppose
$b\mapsto B_b$ maps [Baire space](../spaces/baire-space/index.md)
onto $\mathcal I$ and $\{b\mid x\in B_b\}$ is clopen for each $x\in X$.

Let $S_n\in\mathcal I^\perp$ for $n\in\mathbb N$. Suppose that each
$A\in\mathcal I^\perp$ has finite intersection with $S_n$ for all
but finitely many $n$. Then there are $T_n\subseteq S_n$ with
$S_n\setminus T_n$ finite such that every $A\in\mathcal I^\perp$
is disjoint from $T_n$ for all but finitely many $n$.

## Proof

The [countable cover for these rows](transversal-row-cover.md)
gives sets $E_j$ such that each $A\in\mathcal I^\perp$ is contained
in some $E_j$, and each $E_j$ has finite intersection with all
but finitely many rows.

Use the construction of the [trimming lemma](transversal-trimming.md).
At row $n$ consider only the first $n+1$ tests. Put
$$
 T_n=S_n\setminus
 \bigcup_{\substack{j\le n\\ E_j\cap S_n\text{ finite}}}
 (E_j\cap S_n).
$$
This removes only finitely many points. Given $A\in\mathcal I^\perp$,
choose $j$ with $A\subseteq E_j$. Whenever $n\ge j$ and
$E_j\cap S_n$ is finite, the deletion removes every point of
$A\cap S_n$. Only finitely many indices fail either condition.
$\blacksquare$

On the union of the surviving rows,
[membership in $\mathcal I$](transversal-row-finite-box.md)
now means meeting each row finitely.

For a [Fréchet–Urysohn space](../properties/frechet-urysohn.md),
taking $\mathcal I^\perp$ to be the sets converging to one point
gives a [thinning criterion from analytic neighbourhood tests](transversal-frechet-thinning.md).
