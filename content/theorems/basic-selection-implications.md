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

For a Lindelöf space $X$, the [selection properties](selection-principles.md) satisfy
$$
\begin{gathered}
\text{Rothberger}\Longrightarrow\text{Menger},\qquad
\text{Hurewicz}\Longrightarrow\text{Menger},\\
\text{Gerlits–Nagy}\Longrightarrow
\text{Rothberger and Hurewicz},\\
S_1(\Gamma,\Gamma)\Longrightarrow\text{Hurewicz},\qquad
S_1(\Gamma,\mathcal O)\Longrightarrow\text{Menger}.
\end{gathered}
$$

## Proof

Single selections give finite selections, proving the first implication.
For a sequence of open covers, if one has a finite subcover, select that subcover and choose empty finite families at all other indices.
If none has a finite subcover, Hurewicz selections give finite unions covering $X$, so all the selected members together cover $X$.
This proves Hurewicz implies Menger.

For each open cover with no finite subcover, take a countable subcover $U_0,U_1,\ldots$ and form its increasing initial unions $V_m=U_0\cup\cdots\cup U_m$.
All $V_m$ are proper, and each point eventually belongs to them.
As in the [sigma compact argument](sigma-compact-hurewicz.md), their family is a $\gamma$-cover.
Applying $S_1(\Gamma,\Gamma)$ to these families gives Hurewicz selections from the original covers.
Applying $S_1(\Gamma,\mathcal O)$ gives finite selections covering $X$; the finite-subcover case was already handled.

A Gerlits–Nagy space satisfies $S_1(\Gamma,\Gamma)$ because every $\gamma$-cover is an $\omega$-cover.
It also satisfies $S_1(\Omega,\Omega)$, whose [finite-power theorem](omega-selection-finite-powers.md), with one factor, gives the Rothberger property. $\blacksquare$
