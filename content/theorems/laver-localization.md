---
name: Localization at an intermediate stage of the Laver iteration
kind: general
status: lean
lean: TopologyByExample.Forcing.laverIter_localization
references:
  - {source: laver-1976-consistency-borel-conjecture, locator: 'pp. 159–168', note: 'fusion and finite approximations in the iteration'}
---
## Statement

Let $M$ be a countable transitive model of ZFC. Iterate Laver forcing
with countable supports up to $\kappa=\omega_2^M$. For $\delta\le\kappa$
write $M_\delta$ for the extension at stage $\delta$.

Given $f\in\omega^\omega\cap M_\delta$ and
$g\in\omega^\omega\cap M_\kappa$, there are $w\in\omega^\omega\cap M$
and a sequence $(A_n)$ in $M_\delta$ such that
$$
 A_n\subseteq\{0,\ldots,f(n)\},\quad |A_n|\le w(n),\quad
 g(n)\le f(n)\ \Longrightarrow\ g(n)\in A_n.
$$

## Proof

Fix names for both functions. At step $n$ of a fusion protect finitely
many active coordinates. In each tree keep the stem and all nodes of
length at most $n$ reached from it by taking only the first $n$
successors at each step.

At a single protected coordinate, finitely many colour classes of
conditions which together are predense can be reduced to at most
$(n+1)^n$ classes below a strengthening. At each protected node
there are the $n$ distinguished successors and one further part formed
by the remaining successors. Pure decision handles the latter part
without moving its stem. Repeating down to the protected level gives
the bound. In the iteration one treats the least protected coordinate
first, combining possible continuations over a maximal antichain.
The countable compatibility property of Laver forcing and countable
covering for proper forcing allow a countable choice of branches
which remain predense below a strengthening. Induction gives the
product of the bounds over the protected coordinates.

Strengthen a prefix up to $\delta$ to decide $f(n)=m$. Apply the
finite reduction on the later coordinates to the possible values of
$g(n)$ up to $m$, including in every colour class the conditions
excluding all such values. This gives a list whose size bound is
independent of $m$. Combine the continuations over earlier coordinates
by the same antichain argument, this time requiring only that prefixes
giving such lists remain dense.

Include every active coordinate eventually and keep it protected
thereafter. Fusion gives a common extension. The bounds form a
sequence $w$ in $M$. This construction works below any starting
condition, so we may take a fusion in the full generic. In $M_\delta$,
for each $n$ choose a witnessing list at a prefix in the initial
generic. Combining that prefix with the fixed tail gives a condition
in the full generic, so the list captures $g(n)$ whenever $g(n)\le f(n)$.
$\blacksquare$
