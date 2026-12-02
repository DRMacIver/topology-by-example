---
name: Selection bounds for small spaces
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.small_selection_bounds
references:
- source: tsaban-2011-selection-survey
  locator: §1, pp. 1–5
- source: tsaban-2017-selection
  locator: Lemmas 1.4 and 2.7
---
## Statement

Let $X$ be second countable.
For the [cardinals](bounding-dominating-splitting-numbers.md) $\mathfrak b,\mathfrak d$ and [selection properties](selection-principles.md),
$$
\begin{aligned}
|X|<\mathfrak b&\Longrightarrow
\text{$X$ is Hurewicz and satisfies }S_1(\Gamma,\Gamma),\\
|X|<\mathfrak d&\Longrightarrow
\text{$X$ is Menger and satisfies }S_1(\Gamma,\Omega)
\text{ and }S_{\mathrm{fin}}(\Omega,\Omega).
\end{aligned}
$$

## Proof

If $X$ is empty, every conclusion is vacuous.
For open covers of a nonempty $X$, choose countable subcovers and enumerate each as $(U_{n,m})_m$.
Let $f_x(n)$ be an index of a member containing $x$.
If $|X|<\mathfrak b$, a common eventual bound $g$ for these functions makes the first $g(n)+1$ members cover each $x$ eventually.
For input covers having no finite subcover, their finite unions therefore form a $\gamma$-cover, as in the [sigma compact proof](sigma-compact-hurewicz.md).
If $|X|<\mathfrak d$, choose $g$ which is not eventually below any $f_x$.
Each $x$ is covered by the first $g(n)+1$ members for some $n$, proving Menger.

For $\gamma$-covers, choose countably many distinct members $U_{n,m}$ from each.
Each point belongs to all sufficiently late members; let $f_x(n)$ be a threshold.
A common eventual bound when $|X|<\mathfrak b$ makes $U_{n,g(n)}$ eventually contain every point.
The resulting family is infinite and is a $\gamma$-cover.

For $S_1(\Gamma,\Omega)$ use thresholds $f_F(n)$ for each finite set $F\subseteq X$.
When $|X|<\mathfrak d$, the family of finite subsets also has size less than $\mathfrak d$: for infinite $X$ it has size $|X|$, and for finite $X$ it is finite.
Choose $g$ not eventually below any $f_F$.
Some selected $U_{n,g(n)}$ contains each $F$, giving an $\omega$-cover.

Finally, an open $\omega$-cover of a second-countable space has a countable $\omega$-subcover.
For each $k$, the sets $U^k$ cover $X^k$; take a countable subcover and combine these choices over $k$.
For a sequence of these enumerations, let $f_F(n)$ be an index of a member containing $F$.
Choose $g$ missing eventual domination by all $f_F$ and select the first $g(n)+1$ members at index $n$.
Their combined family contains a member covering each finite $F$, proving $S_{\mathrm{fin}}(\Omega,\Omega)$. $\blacksquare$
