---
name: 'Critical sizes for three single-selection properties'
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.critical_open_single
references:
  - source: tsaban-2011-selection-survey
    locator: §3.1, Figure 3
---
## Statement

For the [open selection properties](selection-principles.md) on
real subspaces the [critical cardinals](selection-critical-cardinals.md) are
$$
\begin{aligned}
 \operatorname{non}(S_1(\Omega,\Gamma))&=\mathfrak p,\\
 \operatorname{non}(S_1(\Omega,\Omega))
   =\operatorname{non}(S_1(\mathcal O,\mathcal O))
   &=\operatorname{cov}(\mathcal M).
\end{aligned}
$$

## Proof

First take a second countable space of size less than
[the pseudo-intersection number](../axioms/pseudo-intersection-number-continuum.md).
Each open $\omega$-cover has a countable $\omega$-subcover,
by taking countable subcovers of the covers by powers of its
members in all finite powers. Enumerate the subcover without
repetition. For each point take the set of indices covering it.
Finite intersections are infinite, since one can avoid finitely
many members by adding a point outside each to the finite test set.
An infinite pseudo-intersection now yields a $\gamma$-subcover.
This gives [single selection](gamma-cover-diagonal-selection.md).

Conversely, take a family of size $\mathfrak p$ with infinite
finite intersections and no infinite pseudo-intersection. View
its characteristic functions as a subspace of the Cantor set.
Discard the finitely many coordinates common to all the sets.
The tests for membership at the remaining coordinates give a
clopen $\omega$-cover. A $\gamma$-subcover would yield an
infinite pseudo-intersection by choosing one representative
coordinate per distinct test.

Now suppose the space has size less than
$\operatorname{cov}(\mathcal M)$. For a sequence of countable
$\omega$-covers choose, for each finite set, an index in each
cover that covers the set. There are fewer than
$\operatorname{cov}(\mathcal M)$ resulting functions. The
[agreement characterization](meagre-covering-agreement.md)
supplies one function agreeing with each somewhere. Its choices
are an $\omega$-cover. The same argument for points gives
Rothberger selection from countable ordinary covers. Second
countability allows the countable reductions in both cases.

For sharpness take the [non-Rothberger example](meagre-covering-non-rothberger.md)
of size $\operatorname{cov}(\mathcal M)$ in Baire space and
embed it in the real line. It also fails $S_1(\Omega,\Omega)$
by the [finite-power criterion](selection-finite-powers.md). $\blacksquare$
