---
name: Maximal almost-disjoint family spaces are pseudocompact
kind: general
status: lean
lean: TopologyByExample.PsiSpace.pseudocompactSpace
references:
- source: gillman-jerison
  locator: Problem 5I.5, p. 79
concerns:
  spaces:
  - mad-psi-space
---
## Statement

Let $\mathcal A$ be any maximal almost-disjoint family of infinite subsets of $\mathbb N$. Give $\Psi(\mathcal A)=\mathbb N\sqcup\{p_A:A\in\mathcal A\}$ isolated natural points and neighbourhoods $\{p_A\}\cup(A\setminus F)$ at $p_A$, for finite $F\subseteq\mathbb N$. Then $\Psi(\mathcal A)$ is pseudocompact.

## Proof

Let $f$ be a continuous real function. If its values on the natural points were unbounded above, choose $u_n\in\mathbb N$ with $f(u_n)>n$. The range of $u_n$ is infinite, so maximality gives $A\in\mathcal A$ meeting it infinitely often. Continuity at $p_A$ bounds $f$ above on all but finitely many points of $A$. Remove those exceptions and the finitely many terms $u_n$ whose indices are below that bound. A remaining point of $A\cap\{u_n:n\in\mathbb N\}$ contradicts the bound. Thus $f$ is bounded above on the dense natural points, hence on the whole space. Applying this to $-f$ gives a lower bound. $\blacksquare$
