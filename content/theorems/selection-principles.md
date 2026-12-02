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

Let $\mathcal A,\mathcal B$ be collections of [covers](gamma-and-omega-covers.md) of a space $X$.
The following are selection properties.

- $S_1(\mathcal A,\mathcal B)$ means that for every sequence $\mathcal U_n\in\mathcal A$, one can choose $U_n\in\mathcal U_n$ with $\{U_n:n\in\mathbb N\}\in\mathcal B$.
- $S_{\mathrm{fin}}(\mathcal A,\mathcal B)$ means that one can instead choose finite $\mathcal F_n\subseteq\mathcal U_n$ with $\bigcup_n\mathcal F_n\in\mathcal B$.
- $U_{\mathrm{fin}}(\mathcal A,\mathcal B)$ requires this only for sequences in which no $\mathcal U_n$ has a finite subcover, and asks for $\{\bigcup\mathcal F_n:n\in\mathbb N\}\in\mathcal B$.

Write $\mathcal O$, $\Omega$ and $\Gamma$ for the open covers, open $\omega$-covers and open $\gamma$-covers, respectively.
A space is *Rothberger* if it satisfies $S_1(\mathcal O,\mathcal O)$, *Menger* if it satisfies $S_{\mathrm{fin}}(\mathcal O,\mathcal O)$, and *Hurewicz* if it satisfies $U_{\mathrm{fin}}(\mathcal O,\Gamma)$.
The *Gerlits–Nagy property* is $S_1(\Omega,\Gamma)$.

For every $\mathcal A,\mathcal B$,
$$S_1(\mathcal A,\mathcal B)\Longrightarrow S_{\mathrm{fin}}(\mathcal A,\mathcal B).$$

## Proof

Given the selected members $U_n$, take $\mathcal F_n=\{U_n\}$.
Their combined family is exactly $\{U_n:n\in\mathbb N\}$. $\blacksquare$
