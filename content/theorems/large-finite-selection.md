---
name: 'Menger selection and large covers'
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.sFinite_large_iff
references:
  - source: tsaban-2011-selection-survey
    locator: §2, Figure 1
---
## Statement

Suppose $X$ is Lindelöf and
$\Gamma\subseteq\mathcal A\subseteq\Lambda\subseteq\mathcal B
\subseteq\mathcal O$, where $\Lambda$ denotes
[large open covers](large-cover-thinning.md).
Then $S_{\mathrm{fin}}(\mathcal A,\mathcal B)$ holds exactly when
$X$ is [Menger](selection-principles.md).

## Proof

Given a sequence of ordinary open covers, a finite subcover in
any one term suffices. Otherwise take countable subcovers and replace
each by the increasing sequence of its finite initial unions. These
form a $\gamma$-cover since each point is covered eventually and
no union is the whole space. Finite selections from the new covers
can be unpacked to give finite selections from the original ones.

Conversely, [thin the large covers](large-cover-thinning.md) so
that each set occurs only finitely often and partition the indices
into infinitely many infinite blocks. Use Menger on each block.
Each point lies in infinitely many distinct chosen sets. $\blacksquare$
