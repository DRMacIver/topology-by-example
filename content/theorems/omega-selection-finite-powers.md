---
name: Omega selection and Rothberger finite powers
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.rothberger_finite_power_of_sOne_omega_omega
references:
- source: tsaban-2011-selection-survey
  locator: §1, pp. 1–5
---
## Statement

If a space $X$ satisfies [$S_1(\Omega,\Omega)$](selection-principles.md), then every finite power $X^n$ is Rothberger, including $X^0$.

## Proof

First, $S_1(\Omega,\Omega)$ implies Rothberger.
Given a sequence of open covers, partition its indices into infinitely many infinite sets $I_j$.
For each $j$, consider all finite unions obtained by choosing one member from each of finitely many covers indexed by $I_j$.
Every finite subset of $X$ lies in such a union: assign its points to distinct indices in $I_j$ and choose a cover member containing the assigned point.
If one of these finite unions equals $X$, its choices already give a Rothberger selection; fill the other indices arbitrarily.
Otherwise each resulting family is an open $\omega$-cover.
Apply $S_1(\Omega,\Omega)$ to choose one finite union from each family.
Their union covers $X$.
Expand each chosen union into its choices, and again fill unused indices arbitrarily.
The blocks are disjoint, so each original cover receives only one choice.

Next, $S_1(\Omega,\Omega)$ passes to finite powers.
For $n>0$ and an open $\omega$-cover $\mathcal U$ of $X^n$, consider the open sets $V\subseteq X$ for which $V^n\subseteq U$ for some $U\in\mathcal U$.
This is an $\omega$-cover of $X$.
Indeed, for finite $F\subseteq X$, choose $U$ containing $F^n$.
Choose product neighbourhoods of its finitely many tuples inside $U$.
For each $x\in F$, intersect the finitely many coordinate neighbourhoods attached to its occurrences in those tuples, obtaining $V_x$.
Then $V=\bigcup_{x\in F}V_x$ contains $F$ and satisfies $V^n\subseteq U$.
No such $V$ can be $X$, since $U$ is proper.

Apply $S_1(\Omega,\Omega)$ to these families for a sequence of covers of $X^n$.
Choose corresponding $U_j$ above the selected $V_j^n$.
For any finite subset of $X^n$, collect all its coordinates into a finite subset of $X$.
One $V_j$ contains those coordinates, so $U_j$ contains the original finite subset.
Thus $X^n$ satisfies $S_1(\Omega,\Omega)$ and hence is Rothberger.
The zeroth power is a singleton and is [Rothberger](countable-rothberger.md). $\blacksquare$
