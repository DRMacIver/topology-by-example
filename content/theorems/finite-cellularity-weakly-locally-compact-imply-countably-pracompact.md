---
name: Countable pracompactness from compact neighbourhoods at finite cellularity
kind: implication
hypotheses: [countably-many-regular-open-sets, weakly-locally-compact]
conclusion: countably-pracompact
status: lean
lean: TopologyByExample.CountablyManyRegularOpenSets.countablyPracompact
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
space with [countably many regular open sets](../properties/countably-many-regular-open-sets.md)
is [countably pracompact](../properties/countably-pracompact.md).

## Proof

There are [finitely many irreducible components](finite-regular-open-algebra.md).
For each component $Z$ choose a point $x_Z\in Z$ and a compact
neighbourhood $K_Z$ of $x_Z$ in the whole space.

Every nonempty open set meets some component $Z$. Its trace on $Z$
therefore meets the trace of the interior of $K_Z$, by
hyperconnectedness of $Z$. Thus the union of the finitely many
$K_Z$ is dense and compact, which
[gives countable pracompactness](dense-compact-implies-countably-pracompact.md).
$\blacksquare$
