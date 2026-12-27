---
name: 'Two selection criteria for all finite powers'
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.omega_finite_powers
references:
  - source: tsaban-2011-selection-survey
    locator: §2, Figure 1 and §6.2
---
## Statement

For any space $X$, the following [selection principles](selection-principles.md)
characterize the indicated properties of the finite powers, including $X^0$.

| Property on $X$ | Equivalent condition |
| --- | --- |
| $S_1(\Omega,\Omega)$ | Every finite power is Rothberger |
| $S_{\mathrm{fin}}(\Omega,\Omega)$ | Every finite power is Menger |

## Proof

Suppose first that the powers satisfy the condition on the right.
Partition the indices of a sequence of $\omega$-covers into infinitely
many infinite sets, one for each $k\geq1$. On the part assigned to $k$,
replace each cover by $\{U^k:U\in\mathcal U\}$. This covers $X^k$
because a tuple uses only finitely many points. Apply the ordinary
selection principle there and take the corresponding original members.
Every nonempty finite set is the range of a tuple in some power, so
one of the selected sets contains it. The family is nonempty, and
every member is proper.

For the converse the [single-choice argument](omega-selection-finite-powers.md)
also lifts finite selections. Given an $\omega$-cover of $X^k$, use
all open $V$ with $V^k$ inside a member. For each finite $F\subseteq X$
one member contains $F^k$, and intersecting finitely many neighbourhoods
at each point of $F$ gives such a $V$ containing $F$. Thus selections
on $X$ give $\omega$-covering selections on $X^k$.

To obtain Menger on a positive power, consider a sequence of open covers
there. A finite subcover in any one term suffices. Otherwise all finite
unions in each cover form an $\omega$-cover. Unpack finite selections
of these unions into finite selections of the original members. The
zeroth power is a singleton. $\blacksquare$
