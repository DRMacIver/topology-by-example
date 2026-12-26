---
name: 'Under $\mathsf{PFA}$, countable tightness suffices for the Fréchet–Urysohn property in countably compact completely normal Hausdorff spaces'
kind: general
status: lean
axioms: [pfa]
lean: TopologyByExample.CompactHausdorff.frechet_of_pfa_countablyCompact_t5
concerns:
  properties: [countably-compact, completely-normal, t2, countable-tightness, frechet-urysohn]
---
## Statement

Under the [Proper Forcing Axiom](../axioms/pfa.md), every
[countably compact](../properties/countably-compact.md)
[completely normal](../properties/completely-normal.md)
[Hausdorff](../properties/t2.md) space of
[countable tightness](../properties/countable-tightness.md) is
[Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Given $x\in\overline A$, choose a countable $D\subseteq A$ with
$x\in\overline D$. The [closure of $D$](pfa-compact-frechet-countable-closures.md)
is Fréchet–Urysohn. Since $D$ is dense there, some sequence in $D$ tends
to $x$ in that subspace, hence also in the whole space. $\blacksquare$
