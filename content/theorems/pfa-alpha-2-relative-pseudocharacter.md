---
name: 'Relative $G_\delta$ separation at an $\alpha_2$ point under PFA'
kind: general
concerns:
  properties: [alpha-2, frechet-urysohn, gdelta-points]
axioms: [pfa]
status: lean
lean: TopologyByExample.Alpha.Selects.local_pfa_dichotomy
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
Let $x$ be a point of a space $X$ at which
[$\alpha_2$](../properties/alpha-2.md) holds. Suppose $Y\subseteq X$
satisfies both conditions below.

* For each $y\in Y$ some neighbourhood of $x$ omits $y$.
* Whenever $A\subseteq Y$ and $x\in\overline A$, a sequence in $A$
  converges to $x$.

Then every $G_\delta$ set containing $x$ meets $Y$ if and only if
there is an uncountable $D\subseteq Y$ such that each neighbourhood
of $x$ contains all but finitely many points of $D$.

## Proof

*An uncountable converging set prevents separation.*
Each open set containing $x$ omits only finitely many points of $D$.
A countable intersection of these open sets omits at most countably
many points of $D$.

*Failure of separation gives a converging set.*
Let $\mathcal I$ consist of the countable subsets of $Y$ converging
to $x$ in this cofinite sense. It is closed under taking subsets.
By $\alpha_2$ each sequence of infinite members of $\mathcal I$
admits one member meeting them all infinitely. Apply the
[dichotomy for such families](alpha-two-dichotomy.md) on $Y$.

Suppose $Y=\bigcup_n C_n$ where each $C_n$ meets every member of
$\mathcal I$ in a finite set. If $x\in\overline{C_n}$, choose a
sequence in $C_n$ converging to $x$. Its range belongs to
$\mathcal I$, so the range is finite. Intersecting finitely many
neighbourhoods of $x$, one omitting each point of the range, now
contradicts convergence. Thus $\bigcap_n(X\setminus\overline{C_n})$
would be a $G_\delta$ set containing $x$ and missing $Y$.

The other alternative supplies an uncountable
$D\in\mathcal I^{\perp\perp}$. For every neighbourhood $U$ of $x$,
the set $Y\setminus U$ meets every member of $\mathcal I$ finitely.
Consequently $D\setminus U$ is finite, as required. $\blacksquare$
