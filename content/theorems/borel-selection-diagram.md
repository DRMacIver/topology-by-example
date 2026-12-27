---
name: 'Implications for countable Borel covers'
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.borel_scheepers_diagram
references:
  - source: tsaban-2011-selection-survey
    locator: §2, Figure 2
---
## Statement

For [countable Borel covers](borel-selection-transfer.md) the following
implications hold on every space.
$$
\begin{aligned}
 S_1(\mathcal B_\Omega,\mathcal B_\Gamma)
    &\Rightarrow S_1(\mathcal B_\Gamma,\mathcal B_\Gamma)
              \ \land\ S_1(\mathcal B_\Omega,\mathcal B_\Omega),\\
 S_1(\mathcal B_\Gamma,\mathcal B_\Gamma)
    &\Rightarrow S_1(\mathcal B_\Gamma,\mathcal B_\Omega),\\
 S_1(\mathcal B_\Omega,\mathcal B_\Omega)
    &\Rightarrow S_1(\mathcal B,\mathcal B)
              \ \land\ S_{\mathrm{fin}}(\mathcal B_\Omega,\mathcal B_\Omega),\\
 S_{\mathrm{fin}}(\mathcal B_\Omega,\mathcal B_\Omega)
    &\Rightarrow S_1(\mathcal B_\Gamma,\mathcal B_\Omega),\\
 S_1(\mathcal B_\Gamma,\mathcal B_\Omega)
    &\Rightarrow S_{\mathrm{fin}}(\mathcal B,\mathcal B),\\
 S_1(\mathcal B,\mathcal B)
    &\Rightarrow S_{\mathrm{fin}}(\mathcal B,\mathcal B).
\end{aligned}
$$

## Proof

The cover classes satisfy
$\mathcal B_\Gamma\subseteq\mathcal B_\Omega\subseteq\mathcal B$.
Use these inclusions and the fact that a single choice is finite.
For the third implication use also the
[ordinary-output reduction](borel-open-reductions.md).
For the fourth restrict the input to $\gamma$-covers and apply
[the single-choice equivalence](borel-gamma-input.md). For the
fifth relax the output to ordinary covers and use the same
equivalence for ordinary output. $\blacksquare$
