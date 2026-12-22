---
name: 'Finite powers of an $\omega$-Lindelöf space'
kind: general
concerns:
  properties: [omega-lindelof, lindelof]
status: lean
lean: TopologyByExample.CoverGames.countableSubcover_omega_iff_lindelof_fin
references:
  - {source: sakai-2003-function-spaces, locator: 'Theorem 1, p. 44', note: 'equivalence of the two covering conditions for Tychonoff spaces'}
---
## Statement

A space $X$ is [$\omega$-Lindelöf](../properties/omega-lindelof.md) if and only if
$X^n$ is [Lindelöf](../properties/lindelof.md) for every $n \in \mathbb{N}$.

## Proof

*From $X$ to its finite powers.* The zeroth power is a singleton. For $n \ge 1$
let $\mathcal U$ be an open cover of $X^n$. Consider the open sets $V$ in $X$
such that $V^n$ is covered by finitely many members of $\mathcal U$.

Every finite $F \subseteq X$ lies in one such $V$. For each tuple in $F^n$ choose
a basic open rectangle about it inside a member of $\mathcal U$. For each
$x \in F$ intersect all the factors chosen at occurrences of $x$, in any
coordinate of any tuple. The union $V$ of these neighbourhoods works.
Indeed, for each coordinate of a point of $V^n$ choose an $x$ whose
neighbourhood contains that coordinate. The point lies in the rectangle
chosen for the resulting tuple.

If $X$ qualifies as $V$, there is a finite subcover. Otherwise these sets form
an $\omega$-cover. Take a countable $\omega$-subcover. Its members' powers
cover $X^n$, since the entries of each tuple form a finite set. Taking the
finitely many members of $\mathcal U$ for each power gives a countable subcover.

*From the finite powers to $X$.* For an open $\omega$-cover $\mathcal V$ of $X$,
the sets $V^n$ with $V \in \mathcal V$ cover $X^n$. Choose countably many
members of $\mathcal V$ for each $n$ whose powers still cover $X^n$. The
combined family catches every finite set by taking a tuple listing its points.
$\blacksquare$
