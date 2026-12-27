---
name: 'Three image tests for Borel selection'
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.borel_images
references:
  - source: tsaban-2011-selection-survey
    locator: §§2 and 3.3
    note: Context for the selection properties and the countability question.
---
## Statement

The following conditions on the Borel images of $X$ in
$\mathbb N^{\mathbb N}$ characterize the corresponding
[selections from countable Borel covers](borel-selection-transfer.md).

| Selection | Condition on every Borel image |
| --- | --- |
| $S_{\mathrm{fin}}(\mathcal B,\mathcal B)$ | It is not dominating |
| $U_{\mathrm{fin}}(\mathcal B,\mathcal B_\Omega)$ | It is not [finitely dominating](selection-finite-domination.md) |
| $U_{\mathrm{fin}}(\mathcal B,\mathcal B_\Gamma)$ | It is eventually bounded |

The order used here is [eventual domination](bounding-dominating-splitting-numbers.md).

## Proof

Given a Borel map, give $X$ the topology induced by this map.
It has a countable clopen base of Borel sets. Apply
[Borel transfer](borel-selection-transfer.md) and then the continuous
image tests for [Menger and Hurewicz](selection-continuous-images.md)
and [finite domination](selection-finite-domination.md).

Conversely enumerate each cover and let $f(x)(n)$ be the first
index covering $x$ in cover $n$. This gives a Borel map, since
first membership at a specified index is a finite Boolean
combination of Borel conditions. Choose finite initial parts
of lengths $g(n)$.

* If the image is not dominating, take $g$ exceeding each $f(x)$
  infinitely often. The selected members cover the space.
* If the image is not finitely dominating, take $g$ exceeding
  each finite maximum infinitely often. Thus each finite set
  lies in a single selected union.
* For an eventually bounded image, take $g$ one larger than
  an eventual bound. Each point then lies in all sufficiently
  late selected unions.

In the last two cases the input covers have no finite subcovers,
so the selected unions are proper. In the last case they have
infinite range, since an infinitely repeated proper set would
omit a point infinitely often. $\blacksquare$
