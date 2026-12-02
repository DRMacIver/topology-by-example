---
name: Gamma covers and omega covers
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.IsGammaCover.isOmegaCover
references:
- source: tsaban-2011-selection-survey
  locator: §1, pp. 1–5
---
## Statement

In the terminology of selection principles, a *cover* of $X$ is a nonempty family $\mathcal U$ of proper subsets of $X$ whose union is $X$.
An *$\omega$-cover* is a cover such that each finite subset of $X$ lies in one member.
A *$\gamma$-cover* is an infinite cover such that, for each $x\in X$, only finitely many members omit $x$.
These are families of sets: repeated occurrences of one set do not count as different members.

Every $\gamma$-cover is an $\omega$-cover.

## Proof

Let $F\subseteq X$ be finite.
For each $x\in F$ there are only finitely many members omitting $x$.
Their union over $F$ is a finite family.
Since the cover is infinite, some member lies outside this finite family and therefore contains $F$. $\blacksquare$
