---
name: Locally Hausdorff spaces containing a Cantor set fail the Rothberger property
kind: implication
hypotheses: [locally-hausdorff, contains-cantor-set]
conclusion: ~rothberger
status: lean
lean: TopologyByExample.ContainsCantorSet.not_rothberger_of_locallyHausdorff
---
## Statement

A [locally Hausdorff](../properties/locally-hausdorff.md) space containing
a [Cantor set](../properties/contains-cantor-set.md) cannot be
[Rothberger](../properties/rothberger.md).

## Proof

Suppose such a space $X$ is Rothberger. Then it is
[Menger](rothberger-implies-menger.md) and hence
[Lindelöf](menger-implies-lindelof.md). Since
[Cantor space](../spaces/cantor-set/index.md) is Polish and has no
isolated points, the given copy contains a
[Cantor set closed in $X$](locally-hausdorff-lindelof-closed-cantor.md).
Call this smaller copy $K$.

Given a sequence of open covers of $K$, write each cover member as
$K\cap V$ with $V$ open in $X$ and replace it by $V\cup(X\setminus K)$.
Choose one member from each resulting cover so that the choices cover
$X$. Restricting them to $K$ gives a Rothberger selection for the
original covers. As a compact Hausdorff Rothberger space, $K$ would
be [scattered](compact-t2-rothberger-implies-scattered.md), which
[no Cantor set is](contains-cantor-set-not-scattered.md). $\blacksquare$
