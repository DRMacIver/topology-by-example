---
name: 'Finite powers of Menger ultrafilters'
family: ultrafilter-powers
requires: [ch]
hypothesis: [finite, menger]
hypothesis_phrase: '$J$ is finite and $p$ is Menger'
witness:
  p: 'TopologyByExample.Canjar.slow required_pos_ch'
  J: 'Fin 2'
witness_proofs:
  menger: 'TopologyByExample.Canjar.slow_menger required_pos_ch'
example: 'the square of a Menger ultrafilter'
example_name: 'a Menger ultrafilter square'
order: 3
construction: base
lean:
  module: TopologyByExample.Spaces.CanjarStudy
forms:
  subject: 'a nonempty finite power of a free Menger ultrafilter'
references:
  - source: haberl-szewczak-zdomskyy-2025-menger
    locator: 'p. 17, before Corollary 5.5'
  - source: chodounsky-repovs-zdomskyy-2015-mathias
    locator: 'Claim 5.5, p. 10'
---
## Definition

In the [ultrafilter power](../../families/ultrafilter-powers/index.md)
let $J$ be finite and nonempty and let $p$ be Menger. For example,
under the [continuum hypothesis](../../axioms/ch.md) the uncountable
dominating number equals $\mathfrak c$. Take the square of a
[Menger ultrafilter](../../families/ultrafilter-powers/results/menger.md)
obtained under this equality.

## Description

The space is [$\omega$-Menger](../../families/ultrafilter-powers/values/omega-menger.md).
Nevertheless the [coordinate tests](../../families/ultrafilter-powers/results/polarized.md)
obstruct the polarized partition relation for $\omega$-covers.
The [pseudointersection criterion](../../families/ultrafilter-powers/results/pseudointersection.md)
also gives [countable dense homogeneity](../../families/ultrafilter-powers/values/cdh.md).
