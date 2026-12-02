---
name: Sigma compact spaces are Hurewicz
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.hurewicz_of_sigmaCompact
references:
- source: tsaban-2017-selection
  locator: §2, Hurewicz covering property
---
## Statement

Every sigma compact space is [Hurewicz](selection-principles.md).

## Proof

Write $X=\bigcup_n K_n$, where each $K_n$ is compact, and replace $K_n$ by $K_0\cup\cdots\cup K_n$ to make the sequence increasing.
For open covers $\mathcal U_n$ having no finite subcover, choose finite $\mathcal F_n\subseteq\mathcal U_n$ covering $K_n$.
Each $x\in X$ belongs to $\bigcup\mathcal F_n$ for all sufficiently large $n$.
None of these unions equals $X$.

Their family is infinite: if there were only finitely many distinct unions, choose a point outside each; eventual membership of these finitely many points in the unions gives a contradiction.
For any fixed $x$, all unions omitting it occur among finitely many initial indices.
Thus the family of unions is a $\gamma$-cover. $\blacksquare$
