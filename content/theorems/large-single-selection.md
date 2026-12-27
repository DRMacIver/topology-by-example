---
name: 'Rothberger selection and large covers'
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.sOne_large_iff
references:
  - source: tsaban-2011-selection-survey
    locator: §2, Figure 1
---
## Statement

Suppose $X$ is Lindelöf and
$\Omega\subseteq\mathcal A\subseteq\Lambda\subseteq\mathcal B
\subseteq\mathcal O$, where $\Lambda$ denotes
[large open covers](large-cover-thinning.md).
Then $S_1(\mathcal A,\mathcal B)$ holds exactly when $X$ is
[Rothberger](selection-principles.md).

## Proof

For the forward implication $S_1(\Omega,\mathcal O)$ suffices.
Partition a sequence of ordinary covers into infinite blocks.
In each block form all finite unions obtained by choosing one
member from each of finitely many distinct covers. If any union
is the whole space, complete those choices arbitrarily. Otherwise
each block gives an $\omega$-cover, since we can assign distinct
indices to the points of a finite set. Choose one union per block
to cover the space, unpack the choices and complete them.

Conversely, thin a sequence of large covers so that
[no member recurs infinitely often](large-cover-thinning.md).
Partition the sequence into infinitely many infinite blocks and
use Rothberger selection on each. Each point is covered in every
block, hence by infinitely many distinct members. $\blacksquare$
