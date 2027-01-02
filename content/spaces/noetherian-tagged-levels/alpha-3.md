---
value: true
status: lean
lean: TopologyByExample.TaggedLevels.Blocks.alpha_three
---
Fix $x$. Form the [Ψ-space](../../families/psi-spaces/index.md)
$Y_x$ of the traces $C_f$ missing $x$. This retains the isolated
natural numbers of the Ψ-space used in the
[tagged level compactum](../tagged-level-compactum/index.md) and
just the tips $p_f$ for which $x\notin C_f$. The basic neighbourhoods
at each retained tip are unchanged, so $Y_x$ carries the subspace
topology.

The [continuous injection into the Cantor square](../tagged-level-compactum/results/cantor-labels.md)
restricts to $Y_x$, making it [submetrizable](../../properties/submetrizable.md).
The Ψ-space $Y_x$ also has a
[base of compact open sets](../../families/psi-spaces/values/compact-open-basis.md).
Thus each point has a compact neighbourhood and $Y_x$ is
[weakly locally compact](../../properties/weakly-locally-compact.md).
Its [one-point compactification has $\alpha_3$](../../theorems/one-point-submetrizable-alpha-3.md).

Let $A_n$ be countably infinite sets converging to $x$. As sets of
isolated natural points they [converge to infinity](../../theorems/compact-psi-convergence.md)
in this compactification, since they
[meet every retained trace finitely](results/convergence.md).
Apply $\alpha_3$ there to obtain
a countably infinite $A\subseteq\bigcup_n A_n$ converging to infinity
and meeting infinitely many $A_n$ in infinite sets. All points of $A$
are natural numbers, so the same equivalence gives convergence to $x$
in the Noetherian space. $\blacksquare$

Applying this to disjoint sets gives the
[partial transversal dichotomy](../../theorems/alpha-3-implies-partial-transversal-dichotomy.md).
