---
name: Single, finite and finite-union selections
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.SOne.sFinite
references:
- source: tsaban-2011-selection-survey
  locator: §1, pp. 1–5
---
## Statement

Let $\mathcal{A}$ and $\mathcal{B}$ be collections of families of subsets of a set $X$.
The three basic selection properties for $\mathcal{A}$ and $\mathcal{B}$ are defined as follows.

- $S_1(\mathcal{A}, \mathcal{B})$ holds if, for every sequence $(\mathcal{U}_n)_{n \in \mathbb{N}}$ in $\mathcal{A}$, one can choose $U_n \in \mathcal{U}_n$ for each $n$ such that $\{U_n : n \in \mathbb{N}\} \in \mathcal{B}$.
- $S_{\mathrm{fin}}(\mathcal{A}, \mathcal{B})$ holds if, for every sequence $(\mathcal{U}_n)_{n \in \mathbb{N}}$ in $\mathcal{A}$, one can choose finite subfamilies $\mathcal{F}_n \subseteq \mathcal{U}_n$ such that $\bigcup_{n \in \mathbb{N}} \mathcal{F}_n \in \mathcal{B}$.
- $U_{\mathrm{fin}}(\mathcal{A}, \mathcal{B})$ holds if, for every sequence $(\mathcal{U}_n)_{n \in \mathbb{N}}$ in $\mathcal{A}$ such that no $\mathcal{U}_n$ has a finite subcover of $X$, one can choose finite subfamilies $\mathcal{F}_n \subseteq \mathcal{U}_n$ such that $\{\bigcup \mathcal{F}_n : n \in \mathbb{N}\} \in \mathcal{B}$.

For a topological space $X$, write $\mathcal{O}$, $\Omega$ and $\Gamma$ for the collections of open [covers](gamma-and-omega-covers.md), open $\omega$-covers and open $\gamma$-covers of $X$, respectively.
A space $X$ is *Rothberger* if it satisfies $S_1(\mathcal{O}, \mathcal{O})$, *Menger* if it satisfies $S_{\mathrm{fin}}(\mathcal{O}, \mathcal{O})$, and *Hurewicz* if it satisfies $U_{\mathrm{fin}}(\mathcal{O}, \Gamma)$; it has the *Gerlits–Nagy property* if it satisfies $S_1(\Omega, \Gamma)$.

For every pair of collections $\mathcal{A}$ and $\mathcal{B}$ of families of subsets of $X$,
$$S_1(\mathcal{A}, \mathcal{B}) \Longrightarrow S_{\mathrm{fin}}(\mathcal{A}, \mathcal{B}).$$

## Proof

Suppose $S_1(\mathcal{A}, \mathcal{B})$ holds, and let $(\mathcal{U}_n)_{n \in \mathbb{N}}$ be a sequence in $\mathcal{A}$.
Choose $U_n \in \mathcal{U}_n$ for each $n \in \mathbb{N}$ such that $\{U_n : n \in \mathbb{N}\} \in \mathcal{B}$.
Taking the finite subfamilies $\mathcal{F}_n = \{U_n\} \subseteq \mathcal{U}_n$ gives
$$\bigcup_{n \in \mathbb{N}} \mathcal{F}_n = \{U_n : n \in \mathbb{N}\} \in \mathcal{B}. \quad \blacksquare$$

In particular, taking $\mathcal{A} = \mathcal{B} = \mathcal{O}$, every Rothberger space is Menger.
