---
name: Every Noetherian space is ω-Rothberger
kind: implication
hypotheses: [noetherian]
conclusion: omega-rothberger
status: lean
lean: TopologyByExample.CoverGames.noetherian_omega
---
## Statement

Every [Noetherian](../properties/noetherian.md) space is
[ω-Rothberger](../properties/omega-rothberger.md).

## Proof

Let $(\mathcal U_n)_{n\in\mathbb N}$ be a sequence of open $\omega$-covers of $X$.
After choosing $U_i\in\mathcal U_i$ for $i<n$, form all intersections
$$
C_F=\bigcap_{i\in F}(X\setminus U_i),\qquad F\subseteq\{0,\ldots,n-1\},
$$
including $C_\varnothing=X$. Pick one point from each nonempty intersection.
There are only finitely many, so some $U_n\in\mathcal U_n$ contains all the chosen points.

Fix $x\in X$. Among all the $C_F$ containing $x$ that occur at any stage there is
a minimal one, since the closed sets satisfy the descending chain condition.
Once this $C_F$ has appeared, every subsequent $U_n$ meets it. If $x\notin U_n$,
then $C_{F\cup\{n\}}$ is a proper subset still containing $x$, a contradiction.
Thus every finite set lies in all but finitely many of the $U_n$, and each $U_n$
is a proper subset of $X$. $\blacksquare$
