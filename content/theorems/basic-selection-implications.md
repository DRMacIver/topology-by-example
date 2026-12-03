---
name: Implications between covering selections
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.basic_selection_implications
references:
- source: tsaban-2011-selection-survey
  locator: §1, pp. 1–5
---
## Statement

For a [Lindelöf](../properties/lindelof.md) space $X$, the [selection properties](selection-principles.md) satisfy
$$
\begin{gathered}
\text{Rothberger} \Longrightarrow \text{Menger}, \qquad
\text{Hurewicz} \Longrightarrow \text{Menger}, \\
\text{Gerlits–Nagy} \Longrightarrow \text{Rothberger and Hurewicz}, \\
S_1(\Gamma, \Gamma) \Longrightarrow \text{Hurewicz}, \qquad
S_1(\Gamma, \mathcal{O}) \Longrightarrow \text{Menger}.
\end{gathered}
$$

## Proof

*Rothberger implies Menger.* This is the general implication [$S_1(\mathcal{O}, \mathcal{O}) \Longrightarrow S_{\mathrm{fin}}(\mathcal{O}, \mathcal{O})$](selection-principles.md), obtained by taking singleton finite subfamilies.

*Hurewicz implies Menger.* Let $(\mathcal{U}_n)_{n \in \mathbb{N}}$ be a sequence of open covers of $X$. If some $\mathcal{U}_k$ has a finite subcover $\mathcal{F}_k$, choose $\mathcal{F}_k$ at index $k$ and $\mathcal{F}_n = \emptyset$ for all $n \ne k$; then $\bigcup_{n \in \mathbb{N}} \mathcal{F}_n = \mathcal{F}_k$ covers $X$. Otherwise no $\mathcal{U}_n$ has a finite subcover, so the Hurewicz property $U_{\mathrm{fin}}(\mathcal{O}, \Gamma)$ yields finite subfamilies $\mathcal{F}_n \subseteq \mathcal{U}_n$ such that $\{\bigcup \mathcal{F}_n : n \in \mathbb{N}\}$ is a $\gamma$-cover of $X$. In particular, every point of $X$ belongs to $\bigcup \mathcal{F}_n$ for some $n$, so $\bigcup_{n \in \mathbb{N}} \mathcal{F}_n$ covers $X$.

*$S_1(\Gamma, \Gamma)$ implies Hurewicz, and $S_1(\Gamma, \mathcal{O})$ implies Menger.* Suppose $(\mathcal{U}_n)_{n \in \mathbb{N}}$ is a sequence of open covers of $X$ none of which has a finite subcover. Because $X$ is Lindelöf, each $\mathcal{U}_n$ has a countable subcover; since $\mathcal{U}_n$ has no finite subcover, this subcover is countably infinite and can be enumerated as $(U_{n,m})_{m \in \mathbb{N}}$. Form the increasing unions $V_{n,m} = U_{n,0} \cup \dots \cup U_{n,m}$. Each $V_{n,m}$ is a proper subset of $X$ (otherwise $\mathcal{U}_n$ would have a finite subcover), and every point of $X$ belongs to $V_{n,m}$ for all sufficiently large $m$. As in the [$\sigma$-compact Hurewicz proof](sigma-compact-hurewicz.md), $\mathcal{V}_n = \{V_{n,m} : m \in \mathbb{N}\}$ is an open $\gamma$-cover of $X$. Applying $S_1(\Gamma, \Gamma)$ selects $V_{n, m_n} \in \mathcal{V}_n$ forming a $\gamma$-cover of $X$, and taking $\mathcal{F}_n = \{U_{n,0}, \dots, U_{n, m_n}\}$ verifies the Hurewicz property. Similarly, applying $S_1(\Gamma, \mathcal{O})$ yields finite subfamilies $\mathcal{F}_n \subseteq \mathcal{U}_n$ whose union covers $X$; combining this with the finite-subcover case treated above proves the Menger property.

*Gerlits–Nagy implies Rothberger and Hurewicz.* Every $\gamma$-cover is an $\omega$-cover, so the Gerlits–Nagy property $S_1(\Omega, \Gamma)$ immediately implies both $S_1(\Gamma, \Gamma)$ and $S_1(\Omega, \Omega)$. By the previous step, $S_1(\Gamma, \Gamma)$ implies Hurewicz. By the [finite-power theorem for $S_1(\Omega, \Omega)$](omega-selection-finite-powers.md) with one factor, $S_1(\Omega, \Omega)$ implies Rothberger. $\blacksquare$
