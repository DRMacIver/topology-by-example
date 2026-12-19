---
name: Grouping clopen ω-subcovers gives ω-Lindelöfness
kind: general
concerns:
  properties: [omega-lindelof, zero-dimensional, omega-choose-groupable]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.omegaLindelof_of_clopen_groupable
---
## Statement

Suppose $X$ is [zero-dimensional](../properties/zero-dimensional.md)
and each clopen $\omega$-cover of $X$ contains a
[groupable ω-subcover](../properties/omega-choose-groupable.md).
Then $X$ is [ω-Lindelöf](../properties/omega-lindelof.md).

## Proof

Given an open $\omega$-cover $\mathcal U$, take all clopen sets
contained in some member of $\mathcal U$. These sets are proper.
Each finite $F\subseteq X$ lies in one $U\in\mathcal U$. For each
point of $F$ take a clopen neighbourhood contained in $U$, then
take their union. This gives a single clopen set containing $F$
and contained in $U$.

A groupable $\omega$-subcover of this clopen refinement is countable,
being a countable union of finite blocks. Enlarging each selected set
to a member of $\mathcal U$ gives a countable $\omega$-subcover of
$\mathcal U$. $\blacksquare$
