---
name: 'Finite selections with gamma output'
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.gamma_output
references:
  - source: tsaban-2011-selection-survey
    locator: §2, Figure 1
---
## Statement

In any space, for $\mathcal A=\Omega$ or $\Gamma$,
$$
 S_{\mathrm{fin}}(\mathcal A,\Gamma)\iff S_1(\mathcal A,\Gamma).
$$
Here the [covers](gamma-and-omega-covers.md) are open.

## Proof

Single [selections](selection-principles.md) are already finite.
For $\mathcal A=\Omega$ apply finite selection to a constant sequence.
Each $\omega$-cover then contains a $\gamma$-cover, which gives
[single selection](gamma-cover-diagonal-selection.md).

For $\gamma$ input, choose distinct members $U_{i,k}$, $k\in\mathbb N$,
in each cover $i$. For fixed $n$ the sets
$V_{n,k}=\bigcap_{i\leq n}U_{i,k}$ form a $\gamma$-cover as $k$ varies.
Each point belongs to all sufficiently late sets, and a sequence of
proper sets with this property cannot have finite range.

Use finite selection on these covers. From the resulting $\gamma$-cover
choose distinct selected sets $V_{j_n,k_n}$ with $j_n\geq n$.
This is possible because only finitely many sets were selected at
indices below $n$. Each $U_{n,k_n}$ contains $V_{j_n,k_n}$. The
former sequence therefore contains each point eventually and gives
the required $\gamma$-cover. $\blacksquare$
