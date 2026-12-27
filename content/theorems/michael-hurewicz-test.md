---
name: 'Testing the Hurewicz property by Michael modifications'
kind: general
status: lean
lean: TopologyByExample.MichaelScale.hurewicz_of_products
concerns:
  properties: [hurewicz, lindelof]
axioms: [dominating-number-aleph-one]
references:
  - source: szewczak-tsaban-2017-general-menger
    locator: 'Proposition 3.12 and Theorem 3.13'
---
## Statement

Assume $\mathfrak d=\aleph_1$. Suppose $X$ is Lindelöf and
$X\times M(A)$ is Lindelöf for every Lindelöf
[Michael family $M(A)$](../families/michael-scale-powers/results/bounds.md).
Then $X$ is Hurewicz.

## Proof

Reduce the covers to countable ones and take the first covering
indices as in the [Menger test](michael-menger-test.md). Replace
each sequence by its running maximum plus the index, preserving
open sublevels. An eventual bound would give the desired finite
selections by initial segments.

If there is no bound, enumerate a dominating family in order type
$\omega_1$. At stage $\alpha$ choose a sequence from the image
escaping a common eventual bound for the first $\alpha+1$
dominating functions. Each eventual bound then captures only
countably many chosen sequences. The chosen set is unbounded and
therefore uncountable. Its ranges give a Lindelöf modification by
the [pointwise test](../families/michael-scale-powers/results/bounds.md),
contradicting the [closed relation test](../families/michael-scale-powers/results/obstruction.md). $\blacksquare$
