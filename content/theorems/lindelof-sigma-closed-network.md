---
name: Closed networks modulo compact covers
kind: general
concerns: {properties: [lindelof-sigma, regular]}
status: lean
lean: TopologyByExample.LindelofSigma.iff_closed
---
## Statement

A [regular](../properties/regular.md) space $X$ is a [Lindelöf Σ-space](../properties/lindelof-sigma.md)
if and only if it admits a compact cover with a countable family
$\mathcal N$ as in the definition consisting of closed sets.

## Proof

*Taking closures.* For a compact set $K$ of the given cover inside
an open $U$, choose an open neighbourhood $V$ of $K$ whose closure
lies inside $U$. To obtain $V$, take a neighbourhood at each point of $K$
with closure in $U$ and form a finite union covering $K$. A member $N$ of
the given family lies between $K$ and $V$. Then $K\subseteq\overline N\subseteq U$,
so the closures of the original family work.

*Using a closed family.* The same family meets the defining condition. $\blacksquare$
